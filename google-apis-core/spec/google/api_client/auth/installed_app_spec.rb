require 'spec_helper'

require 'socket'

require 'google/api_client/client_secrets'
require 'google/api_client/auth/installed_app'

describe Google::APIClient::InstalledAppFlow do
  let(:secrets) do 
    file = File.join(FIXTURES_DIR, 'files', 'client_secrets.json')
    Google::APIClient::ClientSecrets.load(file)
  end

  let(:flow_options) do
    {
      client_id: secrets.client_id,
      client_secret: secrets.client_secret,
      scope: 'https://www.googleapis.com/auth/drive.metadata.readonly',
      port: 5000
    }
  end

  subject(:flow) { Google::APIClient::InstalledAppFlow.new(flow_options) }

  context 'initialization' do

    it 'should be valid instance' do
      expect(flow).to be_a Google::APIClient::InstalledAppFlow
    end

    it 'should have valid port' do
      expect(flow.instance_variable_get("@port")).to eq 5000
    end

    it 'should have default port' do
      another_flow = Google::APIClient::InstalledAppFlow.new(
        :client_id => secrets.client_id,
        :client_secret => secrets.client_secret,
        :scope => 'https://www.googleapis.com/auth/drive.metadata.readonly') 
      expect(another_flow.instance_variable_get("@port")).to eq 9292
    end
    
    it 'should have valid client_id' do
      auth = flow.instance_variable_get "@authorization"
      expect(auth.client_id).to eq "898243283568.apps.googleusercontent.com"
    end
    
  end

  describe '#authorize' do
    # A free port for the flow's server. The probe binds the addresses of
    # "localhost" the same way as the server does.
    let(:port) do
      sockets = Socket.tcp_server_sockets('localhost', 0)
      sockets.first.local_address.ip_port.tap { sockets.each(&:close) }
    end
    let(:flow_options) { super().merge(port: port) }
    let(:storage) { double('storage', write_credentials: nil) }

    # Seconds to wait for the flow. Only a flow that misbehaves takes this long.
    let(:wait_limit) { 10 }
    # What a state that the flow generated looks like.
    let(:generated_state) { a_string_matching(/\A\h{64}\z/) }
    # Authorization URLs that the flow opened in the browser.
    let(:opened_urls) { [] }
    # Status and body of the response to each request of the browser.
    let(:responses) { [] }
    # Codes that reached the token endpoint. The request threads of the flow's
    # server add them. Examples read them after the flow has ended.
    let(:exchanged_codes) { [] }

    before do
      # Stand-in for the token endpoint. Its tokens name the exchanged code.
      stub_request(:post, 'https://accounts.google.com/o/oauth2/token').to_return do |request|
        code = URI.decode_www_form(request.body).assoc('code').last
        exchanged_codes << code
        {
          status: 200,
          headers: { 'Content-Type' => 'application/json' },
          body: JSON.generate(access_token: "token-for-#{code}", token_type: 'Bearer', expires_in: 3600)
        }
      end
    end

    # The flow replaces the INT handler of the process and leaves it in place.
    # Put the handler of the test run back after each example.
    around do |example|
      handler = trap('INT', 'DEFAULT')
      trap('INT', handler)
      example.run
      trap('INT', handler)
    end

    # Runs flow.authorize in a thread of its own, like an application that
    # waits for the user, while the example plays the browser. The example
    # takes the authorization URL that the flow opens, passes its `state`
    # value to the block, and sends a request for each target that the block
    # returns to the flow's server. Returns the result of flow.authorize.
    #
    # The Queue hands the URL from the application thread to the example. The
    # application thread closes it at its end, so the example does not wait
    # for the URL of a flow that has ended. Every wait has a limit and the
    # application thread ends with this method, so a flow that does not open
    # the browser or does not end fails the example instead of blocking it.
    def authorize_with_browser(*args)
      urls = Queue.new
      allow(Launchy).to receive(:open) { |url| urls << url }
      application = Thread.new do
        begin
          flow.authorize(*args)
        ensure
          urls.close
        end
      end
      url = urls.pop(timeout: wait_limit)
      raise 'The flow did not open the browser.' unless url

      opened_urls << url
      yield(opened_states.last).each { |target| responses << get(target) }
      raise 'The flow is still waiting.' unless application.join(wait_limit)

      application.value
    ensure
      # Also raises what the flow raised, if it ended that way.
      application&.kill&.join(wait_limit)
    end

    # The `state` values of the authorization URLs that the flow opened.
    def opened_states
      opened_urls.map { |url| Addressable::URI.parse(url).query_values['state'] }
    end

    # Sends a GET request to the flow's server and returns the status and the
    # body of the response. A server that does not answer within the limit
    # fails the example.
    def get(target)
      socket = TCPSocket.new('localhost', port, connect_timeout: wait_limit)
      socket.timeout = wait_limit
      socket.write("GET #{target} HTTP/1.1\r\nHost: localhost:#{port}\r\nConnection: close\r\n\r\n")
      head, body = socket.read.split("\r\n\r\n", 2)
      [head.to_s[/\AHTTP\S+ (\d{3})/, 1].to_i, body]
    rescue SystemCallError => e
      # The server no longer listens.
      [e.class, nil]
    ensure
      socket&.close
    end

    # The target of the request that the authorization server makes the
    # browser send after the user has given consent.
    def user_callback(state, path = '/')
      "#{path}?#{URI.encode_www_form(code: 'user-code', state: state)}"
    end

    it 'should send a random state and exchange the code of the response that returns it' do
      authorization = authorize_with_browser(storage) { |state| [user_callback(state)] }

      expect(opened_states).to match [generated_state]
      expect(responses).to eq [[202, described_class::RESPONSE_BODY]]
      expect(exchanged_codes).to eq ['user-code']
      expect(authorization.access_token).to eq 'token-for-user-code'
      expect(storage).to have_received(:write_credentials).with(authorization)
    end

    it 'should send a new state for every authorization and not accept an earlier one' do
      authorize_with_browser { |state| [user_callback(state)] }
      authorize_with_browser { |state| [user_callback(opened_states.first), user_callback(state)] }

      expect(opened_states.uniq.size).to eq 2
      expect(responses.map(&:first)).to eq [202, 400, 202]
    end

    # Requests that do not return the state of the authorization request. In a
    # target, STATE stands for that state and SIMILAR for another value of the
    # same length.
    {
      'without a state' => '/?code=other-code',
      'with an empty state' => '/?code=other-code&state=',
      'with another state' => '/?code=other-code&state=another-state',
      'with another state of the same length' => '/?code=other-code&state=SIMILAR',
      'with a longer state' => '/?code=other-code&state=STATE0',
      'with the state given twice' => '/?code=other-code&state=STATE&state=STATE',
      'with an error and without a state' => '/?error=access_denied',
      'for another path without a state' => '/favicon.ico'
    }.each do |description, target|
      it "should answer a request #{description} with 400 and keep waiting" do
        authorization = authorize_with_browser(storage) do |state|
          values = { 'STATE' => state.to_s, 'SIMILAR' => state.to_s.tr('0-9a-f', 'a-f0-9') }
          [target.gsub(/STATE|SIMILAR/, values), user_callback(state)]
        end

        expect(responses).to eq [
          [400, 'Missing or invalid state parameter.'],
          [202, described_class::RESPONSE_BODY]
        ]
        expect(exchanged_codes).to eq ['user-code']
        expect(authorization.access_token).to eq 'token-for-user-code'
      end
    end

    {
      'reports an error' => 'error=access_denied',
      'has an empty code' => 'code='
    }.each do |description, query|
      it "should return nil when the response #{description}" do
        authorization = authorize_with_browser(storage) { |state| ["/?#{query}&state=#{state}"] }

        expect(responses).to eq [[202, described_class::RESPONSE_BODY]]
        expect(authorization).to be_nil
        expect(exchanged_codes).to be_empty
        expect(storage).not_to have_received(:write_credentials)
      end
    end

    # The ways to give a state: options for the flow, then for #authorize.
    {
      'the :state option' => [{}, { state: 'given-state' }],
      'the "state" option' => [{}, { 'state' => 'given-state' }],
      'additional parameters' => [{}, { additional_parameters: { state: 'given-state' } }],
      'the flow' => [{ state: 'given-state' }, {}]
    }.each do |source, (extra_flow_options, authorize_options)|
      context "with a state from #{source}" do
        let(:flow_options) { super().merge(extra_flow_options) }

        it 'should send that state and require it from the response' do
          authorization = authorize_with_browser(nil, authorize_options) do |state|
            ['/?code=other-code&state=another-state', user_callback(state)]
          end

          expect(opened_states).to eq ['given-state']
          expect(responses.map(&:first)).to eq [400, 202]
          expect(exchanged_codes).to eq ['user-code']
          expect(authorization.access_token).to eq 'token-for-user-code'
        end
      end
    end

    {
      'an empty :state option' => { state: '' },
      'an empty "state" option' => { 'state' => '' },
      'a nil :state option' => { state: nil }
    }.each do |description, options|
      it "should send a random state when given #{description}" do
        authorization = authorize_with_browser(nil, options) { |state| [user_callback(state)] }

        expect(opened_states).to match [generated_state]
        expect(authorization.access_token).to eq 'token-for-user-code'
      end
    end

    it 'should accept a given state with special characters' do
      given = "a b+c/d=e&f;g#h%i\u00e9"
      authorization = authorize_with_browser(nil, state: given) { |state| [user_callback(state)] }

      expect(opened_states).to eq [given]
      expect(authorization.access_token).to eq 'token-for-user-code'
    end

    it 'should not modify the given options' do
      options = { prompt: 'consent' }.freeze
      authorization = authorize_with_browser(nil, options) { |state| [user_callback(state)] }

      expect(opened_urls.first).to include('prompt=consent')
      expect(opened_states).to match [generated_state]
      expect(authorization.access_token).to eq 'token-for-user-code'
    end

    it 'should accept nil options' do
      authorization = authorize_with_browser(nil, nil) { |state| [user_callback(state)] }

      expect(authorization.access_token).to eq 'token-for-user-code'
    end

    context 'with a redirect URI that has a path' do
      let(:flow_options) { super().merge(redirect_uri: "http://localhost:#{port}/oauth2callback") }

      it 'should accept the response on that path' do
        authorization = authorize_with_browser { |state| [user_callback(state, '/oauth2callback')] }

        expect(authorization.access_token).to eq 'token-for-user-code'
      end
    end

    it 'should neither listen nor open the browser when the authorization URL cannot have a state' do
      expect(WEBrick::HTTPServer).not_to receive(:new)
      expect(Launchy).not_to receive(:open)

      expect { flow.authorize(nil, additional_parameters: { state: '' }) }.to raise_error(ArgumentError, /state/)
    end
  end
end
