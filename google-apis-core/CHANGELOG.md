# Release History

### 1.4.8 (2026-12-20)

#### Bug Fixes

* avoid duplicated range warning in upload URL regex ([#29523](https://github.com/googleapis/google-api-ruby-client/issues/29523)) ([65b9cf4](https://github.com/googleapis/google-api-ruby-client/commit/65b9cf40b4c17d29e974efde6983f9d303d8e5e4)), refs [#29308](https://github.com/googleapis/google-api-ruby-client/issues/29308)

### 1.4.7 (2026-12-15)

#### Documentation

* update redirect YARD documentation 

### 1.4.6 (2026-12-15)

#### Bug Fixes

* decouple redirect middleware and URLs 
* filter cross-origin redirect headers 
* restrict cross-origin redirect methods 

### 1.4.5 (2026-12-15)

#### Bug Fixes

* check the state parameter in InstalledAppFlow responses ([#29301](https://github.com/googleapis/google-api-ruby-client/issues/29301)) 
* disable automatic redirects by default 
* raise RedirectError on unexpected 3xx 
* simplify redirect error and docs 

### 1.4.4 (2026-12-11)

#### Bug Fixes

* reject non-https URLs in BaseService#http on https services ([#29302](https://github.com/googleapis/google-api-ruby-client/issues/29302)) 

### 1.4.3 (2026-12-10)

#### Bug Fixes

* honor disable_universe_domain_check in verify_universe_domain! 
* re-verify batch credentials before execution 
* verify effective credentials in execute_or_queue_command 
* verify outer credentials in batch and batch_upload 

### 1.4.2 (2026-12-07)

#### Bug Fixes

* reject non-https upload URLs on https uploads ([#28926](https://github.com/googleapis/google-api-ruby-client/issues/28926)) 

### 1.4.1 (2026-11-01)

#### Bug Fixes

* bump dependencies representable to ~&gt; 3.3, &gt;= 3.3.1 and multi_json to ~&gt; 1.21, &gt;= 1.21.2 ([#28003](https://github.com/googleapis/google-api-ruby-client/issues/28003)) ([6e0759d](https://github.com/googleapis/google-api-ruby-client/commit/6e0759d7ccbc753ea04793cb991486d7b99faccd)), refs [#26611](https://github.com/googleapis/google-api-ruby-client/issues/26611)

### 1.4.0 (2026-10-22)

#### Features

* allow setting the faraday adapter to use ([#27337](https://github.com/googleapis/google-api-ruby-client/issues/27337)) ([370d8ae](https://github.com/googleapis/google-api-ruby-client/commit/370d8ae750e125066f3c1204b3ceb561d3aca1dd)), refs [#27339](https://github.com/googleapis/google-api-ruby-client/issues/27339)

#### Documentation

* document ClientOptions#adapter requirements and caveats ([#28298](https://github.com/googleapis/google-api-ruby-client/issues/28298)) ([96bd38f](https://github.com/googleapis/google-api-ruby-client/commit/96bd38fcceccfe20f0713545611911604d673f94)), refs [#27337](https://github.com/googleapis/google-api-ruby-client/issues/27337)

### 1.3.2 (2026-10-15)

#### Bug Fixes

* correct ClientSecrets JSON.dump constant ([#28074](https://github.com/googleapis/google-api-ruby-client/issues/28074)) 

### 1.3.1 (2026-10-11)

#### Bug Fixes

* honor max for singular items in PagedResults#each ([#28073](https://github.com/googleapis/google-api-ruby-client/issues/28073)) 

### 1.3.0 (2026-10-04)

#### Features

* implement path validation and traversal checks in HttpCommand ([#27476](https://github.com/googleapis/google-api-ruby-client/issues/27476)) 

### 1.2.5 (2026-07-20)

#### Bug Fixes

* ignore non-2xx status codes in streaming downloads ([#27256](https://github.com/googleapis/google-api-ruby-client/issues/27256)) 

### 1.2.4 (2026-06-28)

#### Bug Fixes

* map sharingRateLimitExceeded to RateLimitError ([#27178](https://github.com/googleapis/google-api-ruby-client/issues/27178)) ([80c0656](https://github.com/googleapis/google-api-ruby-client/commit/80c0656d3933418993f5857b39c6d5bd968a8118)), closes [#26531](https://github.com/googleapis/google-api-ruby-client/issues/26531)

### 1.2.3 (2026-06-10)

#### Bug Fixes

* upgrade addressable dependency to ~&gt; 2.9 ([#26622](https://github.com/googleapis/google-api-ruby-client/issues/26622)) 

### 1.2.2 (2026-06-10)

#### Bug Fixes

* Relax retriable dependency constraint ([#26621](https://github.com/googleapis/google-api-ruby-client/issues/26621)) ([1511d44](https://github.com/googleapis/google-api-ruby-client/commit/1511d44e3945caebf41160e47cc42f7bdfdb5fe2)), closes [#26620](https://github.com/googleapis/google-api-ruby-client/issues/26620)

### 1.2.1 (2026-06-09)

#### Bug Fixes

* Add missing multi_json runtime dependency for representable ([#26612](https://github.com/googleapis/google-api-ruby-client/issues/26612)) ([16afc11](https://github.com/googleapis/google-api-ruby-client/commit/16afc118f58d64a1394f33b76133d69ce4632575)), closes [#26611](https://github.com/googleapis/google-api-ruby-client/issues/26611) [#26613](https://github.com/googleapis/google-api-ruby-client/issues/26613)

### 1.2.0 (2026-06-04)

#### Features

* ruby 3.2 minimum ([#26608](https://github.com/googleapis/google-api-ruby-client/issues/26608)) 

### 1.1.0 (2026-05-17)

#### Features

* adding checksum header ([#25157](https://github.com/googleapis/google-api-ruby-client/issues/25157)) 

### 1.0.2 (2025-09-09)

#### Bug Fixes

* Handle nil response in on_data callback for Faraday streaming ([#24235](https://github.com/googleapis/google-api-ruby-client/issues/24235)) 

### 1.0.1 (2025-08-08)

#### Bug Fixes

* Compute and send content-length header when posting a CompositeIO ([#23864](https://github.com/googleapis/google-api-ruby-client/issues/23864)) 

### 1.0.0 (2025-08-03)

This is a major release that replaces the underlying httpclient library with Faraday ([#23524](https://github.com/googleapis/google-api-ruby-client/issues/23524)). This will ensure the client libraries are on a more stable and better maintained foundation moving forward.

For most users, this change should be transparent. However, if your application depends on the httpclient interfaces, you can retain compatibility with httpclient by pinning the `google-apis-core` gem to `~> 0.18` in your Gemfile. Httpclient-based versions of this gem will remain on the 0.x release train, while Faraday-based versions will occupy the 1.x release train. We will push critical fixes and security updates to both branches for one year until August 2026, but new feature work will take place only on the 1.x branch.

### 0.18.0 (2025-05-22)

#### Features

* Restart & delete resumable upload ([#21896](https://github.com/googleapis/google-api-ruby-client/issues/21896)) 

### 0.17.0 (2025-04-30)

#### Features

* ruby 3.1 minimum, 3.4 default ([#22594](https://github.com/googleapis/google-api-ruby-client/issues/22594)) 
#### Bug Fixes

* Fixed a method redefined warning ([#21572](https://github.com/googleapis/google-api-ruby-client/issues/21572)) 
* Ensure compatibility with frozen string literals ([#21648](https://github.com/googleapis/google-api-ruby-client/issues/21648)) 

### 0.16.0 (2025-01-12)

#### Features

* add ECONNRESET error as retriable error ([#20354](https://github.com/googleapis/google-api-ruby-client/issues/20354)) 

### 0.15.1 (2024-07-29)

#### Bug Fixes

* remove rexml from dependencies ([#19971](https://github.com/googleapis/google-api-ruby-client/issues/19971)) 

### 0.15.0 (2024-05-13)

#### Features

* Introduce api_version to discovery clients ([#18969](https://github.com/googleapis/google-api-ruby-client/issues/18969)) 

### 0.14.1 (2024-03-13)

#### Bug Fixes

* fixes uninitialized Pathname issue ([#18480](https://github.com/googleapis/google-api-ruby-client/issues/18480)) 

### 0.14.0 (2024-02-23)

#### Features

* Update minimum Ruby version to 2.7 ([#17896](https://github.com/googleapis/google-api-ruby-client/issues/17896)) 
#### Bug Fixes

* allow BaseService#root_url to be an Addressable::URI ([#17895](https://github.com/googleapis/google-api-ruby-client/issues/17895)) 

### 0.13.0 (2024-01-26)

#### Features

* Verify credential universe domain against configured universe domain ([#17569](https://github.com/googleapis/google-api-ruby-client/issues/17569)) 

### 0.12.0 (2024-01-22)

#### Features

* Support for universe_domain ([#17131](https://github.com/googleapis/google-api-ruby-client/issues/17131)) 

### 0.11.3 (2024-01-17)

#### Bug Fixes

* download with destination as pathname ([#17120](https://github.com/googleapis/google-api-ruby-client/issues/17120)) 

### 0.11.2 (2023-10-27)

#### Bug Fixes

* update ssl_config to point to system default root CA path ([#16446](https://github.com/googleapis/google-api-ruby-client/issues/16446)) 

### 0.11.1 (2023-07-20)

#### Documentation

* Document send_timeout_sec and fix up some types ([#14907](https://github.com/googleapis/google-api-ruby-client/issues/14907)) 

### 0.11.0 (2023-02-08)

#### Features

* Optimize memory usage when upload chunk size is set to 0 

### 0.10.0 (2023-01-26)

#### Features

* Allow chunk size zero for storage resumable upload ([#13283](https://github.com/googleapis/google-api-ruby-client/issues/13283)) 
* Make chunk size configurable ([#13216](https://github.com/googleapis/google-api-ruby-client/issues/13216)) 

### 0.9.5 (2023-01-12)

#### Bug Fixes

* Improve upload performance for Cloud Storage ([#13213](https://github.com/googleapis/google-api-ruby-client/issues/13213)) 

### 0.9.4 (2023-01-07)

#### Bug Fixes

* Recursively redact unsafe payloads from logs ([#13189](https://github.com/googleapis/google-api-ruby-client/issues/13189)) 

### 0.9.3 (2023-01-04)

#### Bug Fixes

* Removed some dead code ([#13099](https://github.com/googleapis/google-api-ruby-client/issues/13099)) 
* Replace `File.exists?` with `File.exist?` for compatibility with Ruby 3.2 ([#13161](https://github.com/googleapis/google-api-ruby-client/issues/13161)) 

### 0.9.2 (2022-12-13)

#### Bug Fixes

* Update UNSAFE_CLASS_NAMES ([#13030](https://github.com/googleapis/google-api-ruby-client/issues/13030)) 

### 0.9.1 (2022-10-18)

#### Bug Fixes

* Storage upload to handle empty string/file cases ([#12306](https://github.com/googleapis/google-api-ruby-client/issues/12306)) 

### 0.9.0 (2022-09-18)

#### Features

* add support to have invocation-id header ([#11655](https://github.com/googleapis/google-api-ruby-client/issues/11655)) 

### 0.8.0 (2022-09-16)

#### Features

* Add storage upload to move away from unified upload protocol ([#11508](https://github.com/googleapis/google-api-ruby-client/issues/11508)) 

### 0.7.2 (2022-09-15)

#### Bug Fixes

* do not reset query_values in case of form encoding ([#11654](https://github.com/googleapis/google-api-ruby-client/issues/11654)) 

### 0.7.1 (2022-09-14)

#### Bug Fixes

* Revert "chore(core): log errors as error instead of debug([#6494](https://github.com/googleapis/google-api-ruby-client/issues/6494))" ([#11561](https://github.com/googleapis/google-api-ruby-client/issues/11561)) 

### 0.7.0 (2022-06-30)

#### Features

* Add storage specific download to respond with http header 

### 0.6.0 (2022-06-15)

#### Features

* add few more errors as retriable errors

### 0.5.0 (2022-05-15)

#### Features

* Add support for retry options to be configurable

### 0.4.2 (2022-01-21)

#### Bug Fixes

* Support for max elapsed time configuration.

### 0.4.1 (2021-07-19)

* FIX: Prevent duplicated pagination when a response returns an empty string as the next page token.

### 0.4.0 (2021-06-28)

* Expanded googleauth dependency to include future 1.x versions

### 0.3.0 (2021-03-07)

#### Features

* Drop support for Ruby 2.4 and add support for Ruby 3.0

### 0.2.1 (2021-01-25)

#### Bug Fixes

* Add webrick to the gem dependencies, for Ruby 3 compatibility

### 0.2.0 (2021-01-06)

* Munge reported client version so backends can recognize split clients

### 0.1.0 (2021-01-01)

* Initial release, extracted from google-api-client.
