# Copyright 2020 Google LLC
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

require 'google/apis/core/base_service'
require 'google/apis/core/json_representation'
require 'google/apis/core/hashable'
require 'google/apis/errors'

module Google
  module Apis
    module YoutubeV3
      # YouTube Data API v3
      #
      # The YouTube Data API v3 is an API that provides access to YouTube data, such
      #  as videos, playlists, and channels.
      #
      # @example
      #    require 'google/apis/youtube_v3'
      #
      #    Youtube = Google::Apis::YoutubeV3 # Alias the module
      #    service = Youtube::YouTubeService.new
      #
      # @see https://developers.google.com/youtube/
      class YouTubeService < Google::Apis::Core::BaseService
        DEFAULT_ENDPOINT_TEMPLATE = "https://youtube.$UNIVERSE_DOMAIN$/"

        # @return [String]
        #  API key. Your API key identifies your project and provides you with API access,
        #  quota, and reports. Required unless you provide an OAuth 2.0 token.
        attr_accessor :key

        # @return [String]
        #  Available to use for quota purposes for server-side applications. Can be any
        #  arbitrary string assigned to a user, but should not exceed 40 characters.
        attr_accessor :quota_user

        def initialize
          super(DEFAULT_ENDPOINT_TEMPLATE, '',
                client_name: 'google-apis-youtube_v3',
                client_version: Google::Apis::YoutubeV3::GEM_VERSION)
          @batch_path = 'batch'
        end
        
        # Inserts a new resource into this collection.
        # @param [Array<String>, String] part
        #   The *part* parameter serves two purposes in this operation. It identifies the
        #   properties that the write operation will set as well as the properties that
        #   the API response will include.
        # @param [Google::Apis::YoutubeV3::AbuseReport] abuse_report_object
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::YoutubeV3::AbuseReport] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::YoutubeV3::AbuseReport]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def insert_abuse_report(part, abuse_report_object = nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:post, 'youtube/v3/abuseReports', options)
          command.request_representation = Google::Apis::YoutubeV3::AbuseReport::Representation
          command.request_object = abuse_report_object
          command.response_representation = Google::Apis::YoutubeV3::AbuseReport::Representation
          command.response_class = Google::Apis::YoutubeV3::AbuseReport
          command.query['part'] = part unless part.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Returns a list of channel activity events that match the request criteria. For
        # example, you can retrieve events associated with a particular channel or with
        # the authenticated user's channel. Requests that use the `channelId` filter don'
        # t require OAuth 2.0 authorization. Requests that use `mine=true` or `home=true`
        # require authorization. For method-specific error responses, see [activities.
        # list errors](https://developers.google.com/youtube/data/reference/rest/v3/
        # errors#activities_youtube.activities.list). For code examples, see [activities.
        # list code snippets](https://developers.google.com/youtube/data/code_samples/
        # code_snippets?method=activities.list).
        # @param [Array<String>, String] part
        #   Required. Specifies a comma-separated list of one or more `activity` resource
        #   properties that the API response includes. If the parameter identifies a
        #   property that contains child properties, the child properties are included in
        #   the response. For example, in an `activity` resource, the `snippet` property
        #   contains properties that identify the activity type, display title, and
        #   description. Setting `part=snippet` returns all of those nested properties.
        #   Valid values are `contentDetails`, `id`, and `snippet`.
        # @param [String] channel_id
        #   Specifies a unique YouTube channel ID to retrieve that channel's activities.
        #   Specify exactly one filter parameter (`channelId` or `mine`). Requests that
        #   specify `channelId` don't require OAuth 2.0 authorization.
        # @param [Boolean] home
        #   Deprecated: Home activity feeds are no longer supported; use `channelId` or `
        #   mine` to retrieve a channel's activities instead. Requires OAuth 2.0
        #   authorization and returns an empty response when set to `true`.
        # @param [Fixnum] max_results
        #   Specifies the maximum number of items returned in the result set. Acceptable
        #   values are `0` to `50`, inclusive. The default value is `5`.
        # @param [Boolean] mine
        #   Set this parameter's value to `true` to retrieve a feed of the authenticated
        #   user's activities. Requires OAuth 2.0 authorization. Specify exactly one
        #   filter parameter (`channelId` or `mine`).
        # @param [String] page_token
        #   The `pageToken` parameter identifies a specific page in the result set that
        #   should be returned. In an API response, the `nextPageToken` and `prevPageToken`
        #   properties identify other pages that could be retrieved.
        # @param [String] published_after
        #   Specifies the earliest date and time that an activity must occur to be
        #   included in the response.
        # @param [String] published_before
        #   Specifies the latest date and time before which an activity must occur to be
        #   included in the response.
        # @param [String] region_code
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::YoutubeV3::ListActivitiesResponse] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::YoutubeV3::ListActivitiesResponse]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def list_activities(part, channel_id: nil, home: nil, max_results: nil, mine: nil, page_token: nil, published_after: nil, published_before: nil, region_code: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'youtube/v3/activities', options)
          command.response_representation = Google::Apis::YoutubeV3::ListActivitiesResponse::Representation
          command.response_class = Google::Apis::YoutubeV3::ListActivitiesResponse
          command.query['channelId'] = channel_id unless channel_id.nil?
          command.query['home'] = home unless home.nil?
          command.query['maxResults'] = max_results unless max_results.nil?
          command.query['mine'] = mine unless mine.nil?
          command.query['pageToken'] = page_token unless page_token.nil?
          command.query['part'] = part unless part.nil?
          command.query['publishedAfter'] = published_after unless published_after.nil?
          command.query['publishedBefore'] = published_before unless published_before.nil?
          command.query['regionCode'] = region_code unless region_code.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Deletes a specified caption track. If successful, this method returns an HTTP `
        # 204 No Content` response with an empty body. For method-specific error
        # responses, see [captions.delete errors](https://developers.google.com/youtube/
        # data/reference/rest/v3/errors#captions_youtube.captions.delete). For code
        # examples, see [captions.delete code snippets](https://developers.google.com/
        # youtube/data/code_samples/code_snippets?method=captions.delete).
        # @param [String] id
        #   Required. Identifies the caption track to delete, using the `id` property from
        #   a `caption` resource.
        # @param [String] on_behalf_of
        #   ID of the Google+ Page for the channel that the request is be on behalf of
        # @param [String] on_behalf_of_content_owner
        #   Intended exclusively for YouTube content partners and valid only in an
        #   authorized request. Indicates that the request's authorization credentials
        #   identify a YouTube CMS user acting on behalf of the specified content owner,
        #   allowing partners that manage multiple channels to authenticate once and
        #   access data for linked channels.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [NilClass] No result returned for this method
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [void]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def delete_caption(id, on_behalf_of: nil, on_behalf_of_content_owner: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:delete, 'youtube/v3/captions', options)
          command.query['id'] = id unless id.nil?
          command.query['onBehalfOf'] = on_behalf_of unless on_behalf_of.nil?
          command.query['onBehalfOfContentOwner'] = on_behalf_of_content_owner unless on_behalf_of_content_owner.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Downloads a caption track. On success, the HTTP response body contains the raw
        # binary caption file (`Content-Type: application/octet-stream`) rather than a
        # JSON object. By default, the track is returned in its original format (`sbv`
        # for `ASR` tracks) unless `tfmt` is specified, and in its original language
        # unless `tlang` is specified. Calling this method requires permission to edit
        # the video's captions. For method-specific error responses, see [captions.
        # download errors](https://developers.google.com/youtube/data/reference/rest/v3/
        # errors#captions_youtube.captions.download). For code examples, see [captions.
        # download code snippets](https://developers.google.com/youtube/data/
        # code_samples/code_snippets?method=captions.download).
        # @param [String] id
        #   Required. Identifies the caption track to download, using the `id` property
        #   from a `caption` resource.
        # @param [String] on_behalf_of
        #   ID of the Google+ Page for the channel that the request is be on behalf of
        # @param [String] on_behalf_of_content_owner
        #   Intended exclusively for YouTube content partners and valid only in an
        #   authorized request. Indicates that the request's authorization credentials
        #   identify a YouTube CMS user acting on behalf of the specified content owner,
        #   allowing partners that manage multiple channels to authenticate once and
        #   access data for linked channels.
        # @param [String] tfmt
        #   Converts the caption track into a specific format. If omitted, the track is
        #   returned in its original format (`sbv` for `ASR` tracks). Supported values (
        #   case-insensitive) are `sbv` (SubViewer), `scc` (Scenarist Closed Caption), `
        #   srt` (SubRip), `ttml` (Timed Text Markup Language), and `vtt` (WebVTT).
        # @param [String] tlang
        #   Specifies a supported [BCP-47](https://www.rfc-editor.org/info/bcp47/)
        #   language tag to machine-translate the caption track into that language.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [IO, String] download_dest
        #   IO stream or filename to receive content download
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [NilClass] No result returned for this method
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [void]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def download_caption(id, on_behalf_of: nil, on_behalf_of_content_owner: nil, tfmt: nil, tlang: nil, fields: nil, quota_user: nil, download_dest: nil, options: nil, &block)
          if download_dest.nil?
            command = make_simple_command(:get, 'youtube/v3/captions/{id}', options)
          else
            command = make_download_command(:get, 'youtube/v3/captions/{id}', options)
            command.download_dest = download_dest
          end
          command.params['id'] = id unless id.nil?
          command.query['onBehalfOf'] = on_behalf_of unless on_behalf_of.nil?
          command.query['onBehalfOfContentOwner'] = on_behalf_of_content_owner unless on_behalf_of_content_owner.nil?
          command.query['tfmt'] = tfmt unless tfmt.nil?
          command.query['tlang'] = tlang unless tlang.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Uploads a caption track. This method requires a media upload. Send the request
        # to the upload URI; metadata-only requests to the metadata URI fail with `400
        # contentRequired`. Uploaded files must include timing information and conform
        # to these constraints: * **Maximum file size:** 20 MiB (files over 20 MiB up to
        # the 100 MiB upload endpoint limit fail with `503 backendError`; files over 100
        # MiB fail with `413 uploadTooLarge`) * **Accepted media MIME types:** `text/xml`
        # , `application/octet-stream`, `*/*` In the `Caption` request body, specify
        # values for `snippet.videoId`, `snippet.language`, and `snippet.name` (up to
        # 150 UTF-8 bytes). You can optionally set `snippet.isDraft`. Setting any other `
        # snippet` property fails with `400 invalidMetadata`. For method-specific error
        # responses, see [captions.insert errors](https://developers.google.com/youtube/
        # data/reference/rest/v3/errors#captions_youtube.captions.insert). For code
        # examples, see [captions.insert code snippets](https://developers.google.com/
        # youtube/data/code_samples/code_snippets?method=captions.insert).
        # @param [Array<String>, String] part
        #   Required. Specifies the `caption` resource parts that the API response
        #   includes. Set the value to `snippet` (or `id,snippet`); `snippet` is required
        #   because the request body includes the `snippet` object.
        # @param [Google::Apis::YoutubeV3::Caption] caption_object
        # @param [String] on_behalf_of
        #   ID of the Google+ Page for the channel that the request is be on behalf of
        # @param [String] on_behalf_of_content_owner
        #   Intended exclusively for YouTube content partners and valid only in an
        #   authorized request. Indicates that the request's authorization credentials
        #   identify a YouTube CMS user acting on behalf of the specified content owner,
        #   allowing partners that manage multiple channels to authenticate once and
        #   access data for linked channels.
        # @param [Boolean] sync
        #   Deprecated: Auto-syncing through the API is no longer supported; uploaded
        #   caption files must include timing information.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [IO, String] upload_source
        #   IO stream or filename containing content to upload
        # @param [String] content_type
        #   Content type of the uploaded content.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::YoutubeV3::Caption] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::YoutubeV3::Caption]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def insert_caption(part, caption_object = nil, on_behalf_of: nil, on_behalf_of_content_owner: nil, sync: nil, fields: nil, quota_user: nil, upload_source: nil, content_type: nil, options: nil, &block)
          if upload_source.nil?
            command = make_simple_command(:post, 'youtube/v3/captions', options)
          else
            command = make_upload_command(:post, 'youtube/v3/captions', options)
            command.upload_source = upload_source
            command.upload_content_type = content_type
          end
          command.request_representation = Google::Apis::YoutubeV3::Caption::Representation
          command.request_object = caption_object
          command.response_representation = Google::Apis::YoutubeV3::Caption::Representation
          command.response_class = Google::Apis::YoutubeV3::Caption
          command.query['onBehalfOf'] = on_behalf_of unless on_behalf_of.nil?
          command.query['onBehalfOfContentOwner'] = on_behalf_of_content_owner unless on_behalf_of_content_owner.nil?
          command.query['part'] = part unless part.nil?
          command.query['sync'] = sync unless sync.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Returns a list of caption tracks that are associated with a specified video.
        # The API response doesn't contain the actual captions; call `captions.download`
        # to retrieve a caption track. Unauthenticated requests (using an API key) can
        # list servable, non-draft tracks on public videos. Retrieving tracks for
        # private or unlisted videos, or viewing draft or non-servable tracks, requires
        # OAuth 2.0 authorization by a user with access to the video's captions (such as
        # the video owner). Callers without that access receive `404 videoNotFound` for
        # private or unlisted videos, and draft or non-servable tracks are omitted for
        # public videos. For method-specific error responses, see [captions.list errors](
        # https://developers.google.com/youtube/data/reference/rest/v3/errors#
        # captions_youtube.captions.list). For code examples, see [captions.list code
        # snippets](https://developers.google.com/youtube/data/code_samples/
        # code_snippets?method=captions.list).
        # @param [Array<String>, String] part
        #   Required. Specifies a comma-separated list of one or more `caption` resource
        #   parts that the API response includes. Valid values are `id` and `snippet`.
        # @param [String] video_id
        #   Required. Specifies the YouTube video ID of the video for which the API
        #   returns caption tracks.
        # @param [Array<String>, String] id
        #   Specifies one or more IDs identifying the `caption` resources to retrieve.
        #   Each ID must identify a caption track associated with the specified `videoId`.
        # @param [String] on_behalf_of
        #   ID of the Google+ Page for the channel that the request is on behalf of.
        # @param [String] on_behalf_of_content_owner
        #   Intended exclusively for YouTube content partners and valid only in an
        #   authorized request. Indicates that the request's authorization credentials
        #   identify a YouTube CMS user acting on behalf of the specified content owner,
        #   allowing partners that manage multiple channels to authenticate once and
        #   access data for linked channels.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::YoutubeV3::ListCaptionsResponse] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::YoutubeV3::ListCaptionsResponse]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def list_captions(part, video_id, id: nil, on_behalf_of: nil, on_behalf_of_content_owner: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'youtube/v3/captions', options)
          command.response_representation = Google::Apis::YoutubeV3::ListCaptionsResponse::Representation
          command.response_class = Google::Apis::YoutubeV3::ListCaptionsResponse
          command.query['id'] = id unless id.nil?
          command.query['onBehalfOf'] = on_behalf_of unless on_behalf_of.nil?
          command.query['onBehalfOfContentOwner'] = on_behalf_of_content_owner unless on_behalf_of_content_owner.nil?
          command.query['part'] = part unless part.nil?
          command.query['videoId'] = video_id unless video_id.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Updates a caption track. You can change the track's draft status, upload a new
        # caption file for the track, or both. When uploading a replacement caption file,
        # the file must include timing information and conform to these constraints: * *
        # *Maximum file size:** 20 MiB (files over 20 MiB up to the 100 MiB upload
        # endpoint limit fail with `503 backendError`; files over 100 MiB fail with `413
        # uploadTooLarge`) * **Accepted media MIME types:** `text/xml`, `application/
        # octet-stream`, `*/*` In the `Caption` request body, specify `id` to identify
        # the track. Only `snippet.isDraft` is writable; other `snippet` properties are
        # ignored, and omitting `snippet.isDraft` preserves its existing value.
        # Uploading a replacement file for an automatic speech recognition (`ASR`) track
        # fails with `403 forbidden`. For method-specific error responses, see [captions.
        # update errors](https://developers.google.com/youtube/data/reference/rest/v3/
        # errors#captions_youtube.captions.update). For code examples, see [captions.
        # update code snippets](https://developers.google.com/youtube/data/code_samples/
        # code_snippets?method=captions.update).
        # @param [Array<String>, String] part
        #   Required. Identifies both the properties that the write operation sets and the
        #   properties that the API response includes. Set the value to `snippet` (or `id,
        #   snippet`) whenever the request body includes the `snippet` object, such as
        #   when updating `snippet.isDraft`; otherwise, the request fails with `400
        #   unexpectedPart`. If the body omits `snippet`, set the value to `id`. Valid
        #   values are `id` and `snippet`.
        # @param [Google::Apis::YoutubeV3::Caption] caption_object
        # @param [String] on_behalf_of
        #   ID of the Google+ Page for the channel that the request is on behalf of.
        # @param [String] on_behalf_of_content_owner
        #   Intended exclusively for YouTube content partners and valid only in an
        #   authorized request. Indicates that the request's authorization credentials
        #   identify a YouTube CMS user acting on behalf of the specified content owner,
        #   allowing partners that manage multiple channels to authenticate once and
        #   access data for linked channels.
        # @param [Boolean] sync
        #   Deprecated: Auto-syncing through the API is no longer supported; uploaded
        #   caption files must include timing information.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [IO, String] upload_source
        #   IO stream or filename containing content to upload
        # @param [String] content_type
        #   Content type of the uploaded content.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::YoutubeV3::Caption] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::YoutubeV3::Caption]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def update_caption(part, caption_object = nil, on_behalf_of: nil, on_behalf_of_content_owner: nil, sync: nil, fields: nil, quota_user: nil, upload_source: nil, content_type: nil, options: nil, &block)
          if upload_source.nil?
            command = make_simple_command(:put, 'youtube/v3/captions', options)
          else
            command = make_upload_command(:put, 'youtube/v3/captions', options)
            command.upload_source = upload_source
            command.upload_content_type = content_type
          end
          command.request_representation = Google::Apis::YoutubeV3::Caption::Representation
          command.request_object = caption_object
          command.response_representation = Google::Apis::YoutubeV3::Caption::Representation
          command.response_class = Google::Apis::YoutubeV3::Caption
          command.query['onBehalfOf'] = on_behalf_of unless on_behalf_of.nil?
          command.query['onBehalfOfContentOwner'] = on_behalf_of_content_owner unless on_behalf_of_content_owner.nil?
          command.query['part'] = part unless part.nil?
          command.query['sync'] = sync unless sync.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Uploads a channel banner image to YouTube and sets it as the channel's banner.
        # This method requires a media upload: send the image bytes as the media payload
        # to the `/upload` URI rather than in a JSON request body (any JSON metadata
        # payload is ignored). Uploaded images must meet the following requirements: * **
        # Aspect ratio:** 16:9 * **Dimensions:** At least 2048x1152 pixels (recommended:
        # 2560x1440 pixels) * **Maximum file size:** 6 MiB * **Accepted media MIME types:
        # ** `image/jpeg`, `image/png`, `application/octet-stream` (decoded image must
        # be JPEG or PNG) For method-specific error responses, see [channelBanners.
        # insert errors](https://developers.google.com/youtube/data/reference/rest/v3/
        # errors#channelBanners_youtube.channelBanners.insert).
        # @param [Google::Apis::YoutubeV3::ChannelBannerResource] channel_banner_resource_object
        # @param [String] channel_id
        #   Identifies the YouTube channel that receives the uploaded banner image. Use
        #   this parameter when the authenticated user acts as an authorized delegate for
        #   another channel. The caller must have write permission on the specified
        #   channel, or the API returns an HTTP 403 `accountDelegationForbidden` error.
        #   When omitted, the API targets the channel specified by `
        #   onBehalfOfContentOwnerChannel` (if set) or the authenticated user's channel.
        # @param [String] on_behalf_of_content_owner
        #   This parameter is intended exclusively for YouTube content partners. The `
        #   onBehalfOfContentOwner` parameter indicates that the request's authorization
        #   credentials identify a YouTube CMS user who is acting on behalf of the content
        #   owner specified in the parameter value. This parameter is intended for YouTube
        #   content partners that own and manage many different YouTube channels. It
        #   allows content owners to authenticate once and get access to all their video
        #   and channel data, without having to provide authentication credentials for
        #   each individual channel. The CMS account that the user authenticates with must
        #   be linked to the specified YouTube content owner. To upload a banner for a
        #   channel managed by the content owner, also specify the `
        #   onBehalfOfContentOwnerChannel` parameter.
        # @param [String] on_behalf_of_content_owner_channel
        #   This parameter can only be used in a properly [authorized request](https://
        #   developers.google.com/youtube/data/guides/authentication), and is intended
        #   exclusively for YouTube content partners. The `onBehalfOfContentOwnerChannel`
        #   parameter specifies the YouTube channel ID of the channel for which the banner
        #   image is being uploaded. Specify this parameter together with `
        #   onBehalfOfContentOwner` to target a channel managed by the content owner. If `
        #   channelId` is also set, the request targets that channel instead; if neither
        #   is set, the request targets the authenticated user's own channel. This
        #   parameter can only be used with `onBehalfOfContentOwner`, the authenticating
        #   CMS account must be linked to that content owner, and the specified channel
        #   must be linked to that content owner. This parameter allows content owners to
        #   authenticate once and perform actions on behalf of the specified channel
        #   without providing authentication credentials for each separate channel.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [IO, String] upload_source
        #   IO stream or filename containing content to upload
        # @param [String] content_type
        #   Content type of the uploaded content.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::YoutubeV3::ChannelBannerResource] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::YoutubeV3::ChannelBannerResource]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def insert_channel_banner(channel_banner_resource_object = nil, channel_id: nil, on_behalf_of_content_owner: nil, on_behalf_of_content_owner_channel: nil, fields: nil, quota_user: nil, upload_source: nil, content_type: nil, options: nil, &block)
          if upload_source.nil?
            command = make_simple_command(:post, 'youtube/v3/channelBanners/insert', options)
          else
            command = make_upload_command(:post, 'youtube/v3/channelBanners/insert', options)
            command.upload_source = upload_source
            command.upload_content_type = content_type
          end
          command.request_representation = Google::Apis::YoutubeV3::ChannelBannerResource::Representation
          command.request_object = channel_banner_resource_object
          command.response_representation = Google::Apis::YoutubeV3::ChannelBannerResource::Representation
          command.response_class = Google::Apis::YoutubeV3::ChannelBannerResource
          command.query['channelId'] = channel_id unless channel_id.nil?
          command.query['onBehalfOfContentOwner'] = on_behalf_of_content_owner unless on_behalf_of_content_owner.nil?
          command.query['onBehalfOfContentOwnerChannel'] = on_behalf_of_content_owner_channel unless on_behalf_of_content_owner_channel.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Deletes a channel section. For method-specific error responses, see [
        # channelSections.delete errors](https://developers.google.com/youtube/data/
        # reference/rest/v3/errors#channelSections_youtube.channelSections.delete). For
        # code examples, see [channelSections.delete code snippets](https://developers.
        # google.com/youtube/data/code_samples/code_snippets?method=channelSections.
        # delete).
        # @param [String] id
        #   Required. Specifies the ID that uniquely identifies the channel section to
        #   delete. In a `channelSection` resource, the `id` property specifies the
        #   section's ID.
        # @param [String] on_behalf_of_content_owner
        #   This parameter can only be used in a properly [authorized request](https://
        #   developers.google.com/youtube/data/guides/authentication), and is intended
        #   exclusively for YouTube content partners. The `onBehalfOfContentOwner`
        #   parameter indicates that the request's authorization credentials identify a
        #   YouTube CMS user who is acting on behalf of the content owner specified in the
        #   parameter value. This parameter is intended for YouTube content partners that
        #   own and manage many different YouTube channels. It allows content owners to
        #   authenticate once and get access to all their video and channel data, without
        #   having to provide authentication credentials for each individual channel. The
        #   CMS account that the user authenticates with must be linked to the specified
        #   YouTube content owner.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [NilClass] No result returned for this method
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [void]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def delete_channel_section(id, on_behalf_of_content_owner: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:delete, 'youtube/v3/channelSections', options)
          command.query['id'] = id unless id.nil?
          command.query['onBehalfOfContentOwner'] = on_behalf_of_content_owner unless on_behalf_of_content_owner.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Adds a channel section to the authenticated user's channel. A channel can
        # create a maximum of 10 channel sections. In the request body, provide a `
        # channelSection` resource. You must specify `snippet.type`. Depending on `
        # snippet.type`, you must also specify `contentDetails.playlists` (for `
        # singlePlaylist` or `multiplePlaylists`) or `contentDetails.channels` (for `
        # multipleChannels`), and you should specify `snippet.title` (for `
        # multiplePlaylists` or `multipleChannels`). You can set values for `snippet.
        # type`, `snippet.title`, `snippet.position`, `contentDetails.playlists`, and `
        # contentDetails.channels`. For method-specific error responses, see [
        # channelSections.insert errors](https://developers.google.com/youtube/data/
        # reference/rest/v3/errors#channelSections_youtube.channelSections.insert). For
        # code examples, see [channelSections.insert code snippets](https://developers.
        # google.com/youtube/data/code_samples/code_snippets?method=channelSections.
        # insert).
        # @param [Array<String>, String] part
        #   Required. Serves two purposes in this operation: identifies the properties
        #   that the write operation sets and the properties that the API response
        #   includes. Valid values are `contentDetails`, `id`, and `snippet`. You must
        #   include `snippet`, and you must also include `contentDetails` when `snippet.
        #   type` is `singlePlaylist`, `multiplePlaylists`, or `multipleChannels`.
        # @param [Google::Apis::YoutubeV3::ChannelSection] channel_section_object
        # @param [String] on_behalf_of_content_owner
        #   This parameter can only be used in a properly [authorized request](https://
        #   developers.google.com/youtube/data/guides/authentication), and is intended
        #   exclusively for YouTube content partners. The `onBehalfOfContentOwner`
        #   parameter indicates that the request's authorization credentials identify a
        #   YouTube CMS user who is acting on behalf of the content owner specified in the
        #   parameter value. This parameter is intended for YouTube content partners that
        #   own and manage many different YouTube channels. It allows content owners to
        #   authenticate once and get access to all their video and channel data, without
        #   having to provide authentication credentials for each individual channel. The
        #   CMS account that the user authenticates with must be linked to the specified
        #   YouTube content owner. To add a channel section to a channel managed by the
        #   content owner, also specify the `onBehalfOfContentOwnerChannel` parameter.
        # @param [String] on_behalf_of_content_owner_channel
        #   This parameter can only be used in a properly [authorized request](https://
        #   developers.google.com/youtube/data/guides/authentication), and is intended
        #   exclusively for YouTube content partners. The `onBehalfOfContentOwnerChannel`
        #   parameter specifies the YouTube channel ID of the channel to which the channel
        #   section is being added. Specify this parameter together with `
        #   onBehalfOfContentOwner` to target a channel managed by the content owner;
        #   without it, the request targets the authenticated user's own channel. This
        #   parameter can only be used with `onBehalfOfContentOwner`, the authenticating
        #   CMS account must be linked to that content owner, and the specified channel
        #   must be linked to that content owner. This parameter allows content owners to
        #   authenticate once and perform actions on behalf of the specified channel
        #   without providing authentication credentials for each separate channel.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::YoutubeV3::ChannelSection] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::YoutubeV3::ChannelSection]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def insert_channel_section(part, channel_section_object = nil, on_behalf_of_content_owner: nil, on_behalf_of_content_owner_channel: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:post, 'youtube/v3/channelSections', options)
          command.request_representation = Google::Apis::YoutubeV3::ChannelSection::Representation
          command.request_object = channel_section_object
          command.response_representation = Google::Apis::YoutubeV3::ChannelSection::Representation
          command.response_class = Google::Apis::YoutubeV3::ChannelSection
          command.query['onBehalfOfContentOwner'] = on_behalf_of_content_owner unless on_behalf_of_content_owner.nil?
          command.query['onBehalfOfContentOwnerChannel'] = on_behalf_of_content_owner_channel unless on_behalf_of_content_owner_channel.nil?
          command.query['part'] = part unless part.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Returns a list of `channelSection` resources that match the API request
        # criteria. Requests that use the `channelId` or `id` filter don't require OAuth
        # 2.0 authorization for public channels. Requests that use `mine=true` or `
        # onBehalfOfContentOwner` require authorization. For method-specific error
        # responses, see [channelSections.list errors](https://developers.google.com/
        # youtube/data/reference/rest/v3/errors#channelSections_youtube.channelSections.
        # list). For code examples, see [channelSections.list code snippets](https://
        # developers.google.com/youtube/data/code_samples/code_snippets?method=
        # channelSections.list).
        # @param [Array<String>, String] part
        #   Required. Specifies a comma-separated list of one or more `channelSection`
        #   resource properties that the API response includes. If the parameter
        #   identifies a property that contains child properties, the child properties are
        #   included in the response. For example, in a `channelSection` resource, the `
        #   snippet` property contains properties such as a display title for the section.
        #   Setting `part=snippet` returns all of those nested properties. Valid values
        #   are `contentDetails`, `id`, and `snippet`.
        # @param [String] channel_id
        #   Specifies a YouTube channel ID to retrieve only that channel's sections.
        #   Specify exactly one filter parameter (`channelId`, `id`, or `mine`). Requests
        #   that specify `channelId` don't require OAuth 2.0 authorization for public
        #   channels.
        # @param [String] hl
        #   Deprecated: Previously supported retrieving localized metadata for a channel
        #   section, which is no longer supported in YouTube Studio or the YouTube app.
        #   When set, the API still validates the value as a supported language code but
        #   ignores it when building the response.
        # @param [Array<String>, String] id
        #   Specifies a comma-separated list of IDs that uniquely identify the `
        #   channelSection` resources to retrieve (up to 50 IDs by default). Specify
        #   exactly one filter parameter (`channelId`, `id`, or `mine`). Requests that
        #   specify `id` don't require OAuth 2.0 authorization for public channels.
        # @param [Boolean] mine
        #   Set this parameter's value to `true` to retrieve a feed of the channel
        #   sections associated with the authenticated user's YouTube channel. Requires
        #   OAuth 2.0 authorization and can't be combined with `onBehalfOfContentOwner`.
        #   Specify exactly one filter parameter (`channelId`, `id`, or `mine`).
        # @param [String] on_behalf_of_content_owner
        #   This parameter can only be used in a properly [authorized request](https://
        #   developers.google.com/youtube/data/guides/authentication), and is intended
        #   exclusively for YouTube content partners. The `onBehalfOfContentOwner`
        #   parameter indicates that the request's authorization credentials identify a
        #   YouTube CMS user who is acting on behalf of the content owner specified in the
        #   parameter value. This parameter is intended for YouTube content partners that
        #   own and manage many different YouTube channels. It allows content owners to
        #   authenticate once and get access to all their video and channel data, without
        #   having to provide authentication credentials for each individual channel. The
        #   CMS account that the user authenticates with must be linked to the specified
        #   YouTube content owner. This parameter can't be combined with `mine=true`.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::YoutubeV3::ListChannelSectionsResponse] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::YoutubeV3::ListChannelSectionsResponse]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def list_channel_sections(part, channel_id: nil, hl: nil, id: nil, mine: nil, on_behalf_of_content_owner: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'youtube/v3/channelSections', options)
          command.response_representation = Google::Apis::YoutubeV3::ListChannelSectionsResponse::Representation
          command.response_class = Google::Apis::YoutubeV3::ListChannelSectionsResponse
          command.query['channelId'] = channel_id unless channel_id.nil?
          command.query['hl'] = hl unless hl.nil?
          command.query['id'] = id unless id.nil?
          command.query['mine'] = mine unless mine.nil?
          command.query['onBehalfOfContentOwner'] = on_behalf_of_content_owner unless on_behalf_of_content_owner.nil?
          command.query['part'] = part unless part.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Updates a channel section. In the request body, provide a `channelSection`
        # resource. You must specify `id` and `snippet.type`. Depending on `snippet.type`
        # , you must also specify `contentDetails.playlists` (for `singlePlaylist` or `
        # multiplePlaylists`) or `contentDetails.channels` (for `multipleChannels`), and
        # you should specify `snippet.title` (for `multiplePlaylists` or `
        # multipleChannels`). You can set values for `snippet.type`, `snippet.title`, `
        # snippet.position`, `contentDetails.playlists`, and `contentDetails.channels`.
        # Omitting `snippet.title` clears the section's existing title. Omitting `
        # contentDetails.playlists` or `contentDetails.channels` doesn't preserve
        # existing values, so you must still provide them when required by `snippet.type`
        # . Omitting `snippet.position` preserves the section's existing position. For
        # method-specific error responses, see [channelSections.update errors](https://
        # developers.google.com/youtube/data/reference/rest/v3/errors#
        # channelSections_youtube.channelSections.update). For code examples, see [
        # channelSections.update code snippets](https://developers.google.com/youtube/
        # data/code_samples/code_snippets?method=channelSections.update).
        # @param [Array<String>, String] part
        #   Required. Serves two purposes in this operation: identifies the properties
        #   that the write operation sets and the properties that the API response
        #   includes. Valid values are `contentDetails`, `id`, and `snippet`. You must
        #   include `snippet`, and you must also include `contentDetails` when `snippet.
        #   type` is `singlePlaylist`, `multiplePlaylists`, or `multipleChannels`.
        # @param [Google::Apis::YoutubeV3::ChannelSection] channel_section_object
        # @param [String] on_behalf_of_content_owner
        #   This parameter can only be used in a properly [authorized request](https://
        #   developers.google.com/youtube/data/guides/authentication), and is intended
        #   exclusively for YouTube content partners. The `onBehalfOfContentOwner`
        #   parameter indicates that the request's authorization credentials identify a
        #   YouTube CMS user who is acting on behalf of the content owner specified in the
        #   parameter value. This parameter is intended for YouTube content partners that
        #   own and manage many different YouTube channels. It allows content owners to
        #   authenticate once and get access to all their video and channel data, without
        #   having to provide authentication credentials for each individual channel. The
        #   CMS account that the user authenticates with must be linked to the specified
        #   YouTube content owner.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::YoutubeV3::ChannelSection] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::YoutubeV3::ChannelSection]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def update_channel_section(part, channel_section_object = nil, on_behalf_of_content_owner: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:put, 'youtube/v3/channelSections', options)
          command.request_representation = Google::Apis::YoutubeV3::ChannelSection::Representation
          command.request_object = channel_section_object
          command.response_representation = Google::Apis::YoutubeV3::ChannelSection::Representation
          command.response_class = Google::Apis::YoutubeV3::ChannelSection
          command.query['onBehalfOfContentOwner'] = on_behalf_of_content_owner unless on_behalf_of_content_owner.nil?
          command.query['part'] = part unless part.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Returns a collection of zero or more `channel` resources that match the
        # request criteria. **Filters:** Every request must specify exactly one of the
        # following filter parameters: `forHandle`, `forUsername`, `id`, `managedByMe`,
        # or `mine`. Omitting a filter or combining multiple filters returns an HTTP 400
        # error. **Authorization:** Public channel data retrieved with the `id`, `
        # forHandle`, or `forUsername` filter doesn't require authorization unless you
        # request `part=auditDetails`. Requests that use `mine`, `managedByMe`, or `
        # onBehalfOfContentOwner` require OAuth 2.0 authorization. Requesting `part=
        # auditDetails` requires an OAuth 2.0 token with the `https://www.googleapis.com/
        # auth/youtubepartner-channel-audit` scope. If the request specifies parts other
        # than `id` and `auditDetails`, the token must also include either the `https://
        # www.googleapis.com/auth/youtube.readonly` or `https://www.googleapis.com/auth/
        # youtubepartner` scope. The channel owner grants access during the audit
        # process, and that access is revoked either when an audit decision is made or
        # two weeks after authorization. See the [channels.list errors](https://
        # developers.google.com/youtube/data/reference/rest/v3/errors#channels_youtube.
        # channels.list) reference for error messages this method returns. For code
        # examples, see [channels.list code snippets](https://developers.google.com/
        # youtube/data/code_samples/code_snippets?method=channels.list).
        # @param [Array<String>, String] part
        #   Required. Specifies a comma-separated list of one or more `channel` resource
        #   properties that the API response includes. If the parameter identifies a
        #   property that contains child properties, the child properties are included in
        #   the response. For example, in a `channel` resource, the `contentDetails`
        #   property contains other properties, such as `uploads`. As such, if you set `
        #   part=contentDetails`, the API response also contains all of those nested
        #   properties. Valid part values are `auditDetails`, `brandingSettings`, `
        #   contentDetails`, `contentOwnerDetails`, `id`, `localizations`, `snippet`, `
        #   statistics`, `status`, and `topicDetails`.
        # @param [String] category_id
        #   Deprecated: This parameter isn't supported.
        # @param [String] for_handle
        #   Specifies a YouTube handle, thereby requesting the channel associated with
        #   that handle. The string can optionally begin with the `@` symbol. For example,
        #   specify `GoogleDevelopers` or `@GoogleDevelopers` for the Google for
        #   Developers channel.
        # @param [String] for_username
        #   Specifies a YouTube username, thereby requesting the channel associated with
        #   that username.
        # @param [String] hl
        #   Instructs the API to return localized resource metadata for a specific
        #   application language that the YouTube website supports. The API returns the
        #   localized metadata in `snippet.localized`. If no localization exists for the
        #   specified language, the API falls back to `snippet.defaultLanguage`. The
        #   parameter value must be a language code included in the list returned by the [`
        #   i18nLanguages.list`](https://developers.google.com/youtube/data/reference/rest/
        #   v3/i18nLanguages/list) method of the [`i18nLanguages`](https://developers.
        #   google.com/youtube/data/reference/rest/v3/i18nLanguages) resource (for example,
        #   `en_US` or `es_MX`).
        # @param [Array<String>, String] id
        #   Specifies a comma-separated list of the YouTube channel ID(s) for the resource(
        #   s) that are being retrieved. A single request can specify up to 50 channel IDs.
        # @param [Boolean] managed_by_me
        #   Indicates whether to return only channels managed by the authenticated YouTube
        #   content owner. This parameter is intended only for YouTube content partners,
        #   and you must also set the `onBehalfOfContentOwner` parameter.
        # @param [Fixnum] max_results
        #   Specifies the maximum number of items that should be returned in the result
        #   set. Acceptable values are `0` to `50`, inclusive. The default value is `5`.
        # @param [Boolean] mine
        #   Indicates whether to return only channels owned by the authenticated user. Set
        #   this parameter to `true` to instruct the API to only return channels owned by
        #   the authenticated user.
        # @param [Boolean] my_subscribers
        #   Return the channels subscribed to the authenticated user
        # @param [String] on_behalf_of_content_owner
        #   Indicates that the request's authorization credentials identify a YouTube CMS
        #   user who is acting on behalf of the content owner specified in the parameter
        #   value. This parameter is intended exclusively for YouTube content partners
        #   that own and manage many different YouTube channels. It allows content owners
        #   to authenticate once and access all their video and channel data, without
        #   having to provide authentication credentials for each individual channel. You
        #   must use OAuth 2.0 authorization when setting this parameter, and the CMS
        #   account that the user authenticates with must be linked to the specified
        #   YouTube content owner. This parameter can't be combined with the `mine` filter,
        #   and is intended for use with the `id` and `managedByMe` filters.
        # @param [String] page_token
        #   Identifies a specific page in the result set that should be returned. In an
        #   API response, the `nextPageToken` property identifies the next page that can
        #   be retrieved.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::YoutubeV3::ListChannelsResponse] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::YoutubeV3::ListChannelsResponse]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def list_channels(part, category_id: nil, for_handle: nil, for_username: nil, hl: nil, id: nil, managed_by_me: nil, max_results: nil, mine: nil, my_subscribers: nil, on_behalf_of_content_owner: nil, page_token: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'youtube/v3/channels', options)
          command.response_representation = Google::Apis::YoutubeV3::ListChannelsResponse::Representation
          command.response_class = Google::Apis::YoutubeV3::ListChannelsResponse
          command.query['categoryId'] = category_id unless category_id.nil?
          command.query['forHandle'] = for_handle unless for_handle.nil?
          command.query['forUsername'] = for_username unless for_username.nil?
          command.query['hl'] = hl unless hl.nil?
          command.query['id'] = id unless id.nil?
          command.query['managedByMe'] = managed_by_me unless managed_by_me.nil?
          command.query['maxResults'] = max_results unless max_results.nil?
          command.query['mine'] = mine unless mine.nil?
          command.query['mySubscribers'] = my_subscribers unless my_subscribers.nil?
          command.query['onBehalfOfContentOwner'] = on_behalf_of_content_owner unless on_behalf_of_content_owner.nil?
          command.query['pageToken'] = page_token unless page_token.nil?
          command.query['part'] = part unless part.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Modifies a channel's metadata, including `brandingSettings`, `localizations`,
        # and `status`. Requires OAuth 2.0 authorization. **Request body properties:**
        # Include `id` in the request body to identify the channel being updated, along
        # with any writable properties for the parts listed in the `part` parameter: * `
        # id` (required) * `brandingSettings.channel.country` * `brandingSettings.
        # channel.defaultLanguage` * `brandingSettings.channel.description` * `
        # brandingSettings.channel.keywords` * `brandingSettings.channel.
        # trackingAnalyticsAccountId` * `brandingSettings.channel.unsubscribedTrailer` *
        # `localizations.(key).title` * `localizations.(key).description` * `status.
        # selfDeclaredMadeForKids` When `part` includes `brandingSettings`, the API
        # overwrites all existing values for writable `brandingSettings.channel`
        # properties. Omitting a writable property clears its existing value, except
        # omitting `brandingSettings.channel.defaultLanguage` sets the default language
        # to `"en"`. The API ignores values supplied for `brandingSettings.channel.title`
        # . It ignores `brandingSettings.image` only when accompanied by `
        # brandingSettings.channel` properties; a `part=brandingSettings` request with
        # only `brandingSettings.image` returns an HTTP 400 error. Use [`channelBanners.
        # insert`](https://developers.google.com/youtube/data/reference/rest/v3/
        # channelBanners/insert) to update the channel banner directly. See the [
        # channels.update errors](https://developers.google.com/youtube/data/reference/
        # rest/v3/errors#channels_youtube.channels.update) reference for error messages
        # this method returns. For code examples, see [channels.update code snippets](
        # https://developers.google.com/youtube/data/code_samples/code_snippets?method=
        # channels.update).
        # @param [Array<String>, String] part
        #   Required. Serves two purposes in this operation: it identifies the properties
        #   that the write operation sets as well as the properties that the API response
        #   includes. The API allows the parameter value to include `brandingSettings`, `
        #   localizations`, `status`, and `id`. You must update `brandingSettings` in a
        #   separate request; it can't be combined with other updatable parts in a single
        #   request. You can combine `localizations` and `status` in the same request.
        #   Each updatable part listed in this parameter must also be included in the
        #   request body, and every updatable part present in the request body must be
        #   listed in this parameter. This method overrides existing values for all
        #   mutable properties contained in the specified parts.
        # @param [Google::Apis::YoutubeV3::Channel] channel_object
        # @param [String] on_behalf_of_content_owner
        #   Indicates that the authenticated user is acting on behalf of the content owner
        #   specified in the parameter value. This parameter is intended exclusively for
        #   YouTube content partners that own and manage many different YouTube channels.
        #   It allows content owners to authenticate once and access all their video and
        #   channel data, without having to provide authentication credentials for each
        #   individual channel. You must use OAuth 2.0 authorization when setting this
        #   parameter, and the actual CMS account that the user authenticates with must be
        #   linked to the specified YouTube content owner. If this parameter is omitted, a
        #   request authenticated with credentials for a CMS content owner user acting on
        #   a managed channel executes under the authenticated user's direct context and
        #   returns an HTTP 403 Forbidden error.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::YoutubeV3::Channel] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::YoutubeV3::Channel]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def update_channel(part, channel_object = nil, on_behalf_of_content_owner: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:put, 'youtube/v3/channels', options)
          command.request_representation = Google::Apis::YoutubeV3::Channel::Representation
          command.request_object = channel_object
          command.response_representation = Google::Apis::YoutubeV3::Channel::Representation
          command.response_class = Google::Apis::YoutubeV3::Channel
          command.query['onBehalfOfContentOwner'] = on_behalf_of_content_owner unless on_behalf_of_content_owner.nil?
          command.query['part'] = part unless part.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Creates a new top-level comment. To add a reply to an existing comment, use
        # the [`comments.insert`](https://developers.google.com/youtube/data/reference/
        # rest/v3/comments/insert) method instead. To add a comment to a post, set the `
        # snippet.postId` property. Comments on posts are in a pilot phase with access
        # limited to select launch partners (approved Google Cloud projects). Broader
        # public API access is planned for General Availability in 2027. In the request
        # body, specify `snippet.topLevelComment.snippet.textOriginal` (1 to 10,000
        # characters after trimming whitespace) and either `snippet.videoId` (for a
        # video comment) or `snippet.postId` (for a post comment, approved projects only)
        # . For method-specific error responses, see [commentThreads.insert errors](
        # https://developers.google.com/youtube/data/reference/rest/v3/errors#
        # commentThreads_youtube.commentThreads.insert). For code examples, see [
        # commentThreads.insert code snippets](https://developers.google.com/youtube/
        # data/code_samples/code_snippets?method=commentThreads.insert).
        # @param [Array<String>, String] part
        #   Required. Identifies the `commentThread` resource properties that the API
        #   response includes. Valid values are `id`, `replies`, and `snippet`. The value
        #   must include `snippet` (for example, `part=snippet`).
        # @param [Google::Apis::YoutubeV3::CommentThread] comment_thread_object
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::YoutubeV3::CommentThread] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::YoutubeV3::CommentThread]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def insert_comment_thread(part, comment_thread_object = nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:post, 'youtube/v3/commentThreads', options)
          command.request_representation = Google::Apis::YoutubeV3::CommentThread::Representation
          command.request_object = comment_thread_object
          command.response_representation = Google::Apis::YoutubeV3::CommentThread::Representation
          command.response_class = Google::Apis::YoutubeV3::CommentThread
          command.query['part'] = part unless part.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Returns a list of comment threads that match the API request parameters.
        # Retrieving comment threads for a post is in a pilot phase with access limited
        # to select launch partners (approved Google Cloud projects). Broader public API
        # access is planned for General Availability in 2027. Requests for public
        # comment threads (`moderationStatus=published` on public videos, posts, or
        # channels) can use an API key without OAuth 2.0 authorization; the listed OAuth
        # scope applies only to authorized requests. Requests that set `moderationStatus=
        # heldForReview`, retrieve comments on members-only videos, or include unlisted
        # video comments in `allThreadsRelatedToChannelId` require OAuth 2.0
        # authorization. For method-specific error responses, see [commentThreads.list
        # errors](https://developers.google.com/youtube/data/reference/rest/v3/errors#
        # commentThreads_youtube.commentThreads.list). For code examples, see [
        # commentThreads.list code snippets](https://developers.google.com/youtube/data/
        # code_samples/code_snippets?method=commentThreads.list).
        # @param [Array<String>, String] part
        #   Required. Specifies a comma-separated list of one or more `commentThread`
        #   resource properties that the API response includes. Valid values are `id`, `
        #   replies`, and `snippet`.
        # @param [String] all_threads_related_to_channel_id
        #   Returns comment threads for all videos associated with the specified channel
        #   ID. Comment threads for posts are omitted even for approved projects, and
        #   comments on unlisted videos are included only when the authorized caller is
        #   the channel owner or a user with permission to manage comments for the channel.
        #   Specify exactly one filter parameter (`allThreadsRelatedToChannelId`, `id`, `
        #   postId`, or `videoId`). This parameter isn't supported with `order=relevance`.
        # @param [String] channel_id
        #   Returns the comment threads for all the channel comments (ie does not include
        #   comments left on videos).
        # @param [Array<String>, String] id
        #   Specifies a comma-separated list of comment thread IDs to retrieve. Specify
        #   exactly one filter parameter (`allThreadsRelatedToChannelId`, `id`, `postId`,
        #   or `videoId`). Up to 50 IDs can be requested per call.
        # @param [Fixnum] max_results
        #   Specifies the maximum number of items returned in the result set. Acceptable
        #   values are `1` to `100`, inclusive. The default value is `20`. This parameter
        #   isn't supported with the `id` parameter.
        # @param [String] moderation_status
        #   Limits the returned comment threads to those with the specified moderation
        #   status. The default value is `published`. The API ignores this parameter when
        #   the request specifies `id` or `order=relevance` (except for deprecated `
        #   likelySpam`, which returns an empty list); with `order=relevance`, the
        #   response contains published comment threads. Setting `moderationStatus=
        #   heldForReview` requires an [authorized request](https://developers.google.com/
        #   youtube/data/guides/authentication) from the channel owner or a user with
        #   permission to manage comments for the channel. Valid values for this method: *
        #   `published` (default): Retrieve threads of published comments. * `
        #   heldForReview`: Retrieve comment threads awaiting review, including comments
        #   classified as likely spam. A thread is included if its top-level comment or at
        #   least one reply is awaiting review. * `likelySpam`: Deprecated. Always returns
        #   an empty list; comments classified as likely spam are returned under `
        #   heldForReview`. The `rejected` enum value isn't supported for this method and
        #   falls back to `published`.
        # @param [String] order
        #   Specifies the order in which the API response lists comment threads. The
        #   default value is `time`. The `relevance` value isn't supported with `
        #   allThreadsRelatedToChannelId` or `searchTerms`, and this parameter isn't
        #   supported with `id`.
        # @param [String] page_token
        #   Identifies a specific page in the result set to return. In an API response,
        #   the `nextPageToken` property identifies the next page that can be retrieved.
        #   This parameter isn't supported with the `id` parameter.
        # @param [String] search_terms
        #   Limits the API response to comment threads containing the specified search
        #   terms. This parameter isn't supported with `id` or `order=relevance`.
        # @param [String] text_format
        #   Specifies whether the API returns comments formatted as HTML or plain text.
        #   The default value is `html`.
        # @param [String] video_id
        #   Returns comment threads associated with the specified video ID. Specify
        #   exactly one filter parameter (`allThreadsRelatedToChannelId`, `id`, `postId`,
        #   or `videoId`).
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::YoutubeV3::ListCommentThreadsResponse] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::YoutubeV3::ListCommentThreadsResponse]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def list_comment_threads(part, all_threads_related_to_channel_id: nil, channel_id: nil, id: nil, max_results: nil, moderation_status: nil, order: nil, page_token: nil, search_terms: nil, text_format: nil, video_id: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'youtube/v3/commentThreads', options)
          command.response_representation = Google::Apis::YoutubeV3::ListCommentThreadsResponse::Representation
          command.response_class = Google::Apis::YoutubeV3::ListCommentThreadsResponse
          command.query['allThreadsRelatedToChannelId'] = all_threads_related_to_channel_id unless all_threads_related_to_channel_id.nil?
          command.query['channelId'] = channel_id unless channel_id.nil?
          command.query['id'] = id unless id.nil?
          command.query['maxResults'] = max_results unless max_results.nil?
          command.query['moderationStatus'] = moderation_status unless moderation_status.nil?
          command.query['order'] = order unless order.nil?
          command.query['pageToken'] = page_token unless page_token.nil?
          command.query['part'] = part unless part.nil?
          command.query['searchTerms'] = search_terms unless search_terms.nil?
          command.query['textFormat'] = text_format unless text_format.nil?
          command.query['videoId'] = video_id unless video_id.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Deletes a comment. Only the comment's author can call this method to delete a
        # comment. Channel owners and moderators can hide unwanted comments by calling `
        # comments.setModerationStatus` with `moderationStatus` set to `rejected`. For
        # error details, see [comments.delete errors](https://developers.google.com/
        # youtube/data/reference/rest/v3/errors#comments_youtube.comments.delete). For
        # code examples, see [comments.delete code snippets](https://developers.google.
        # com/youtube/data/code_samples/code_snippets?method=comments.delete).
        # @param [String] id
        #   Required. The `id` parameter specifies the comment ID for the resource being
        #   deleted.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [NilClass] No result returned for this method
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [void]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def delete_comment(id, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:delete, 'youtube/v3/comments', options)
          command.query['id'] = id unless id.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Creates a reply to an existing comment. To add a top-level comment to a video
        # or a post, use `commentThreads.insert`. Comments on posts are in a pilot phase
        # with access limited to select launch partners (approved Google Cloud projects).
        # Broader public API access is planned for General Availability in 2027.
        # Provide a `comment` resource in the request body that sets `snippet.parentId` (
        # required) to the ID of the parent comment and `snippet.textOriginal` (required)
        # to the reply text. For error details, see [comments.insert errors](https://
        # developers.google.com/youtube/data/reference/rest/v3/errors#comments_youtube.
        # comments.insert). For code examples, see [comments.insert code snippets](https:
        # //developers.google.com/youtube/data/code_samples/code_snippets?method=
        # comments.insert).
        # @param [Array<String>, String] part
        #   Required. The `part` parameter identifies the properties that the API response
        #   includes. Set the parameter value to `snippet`.
        # @param [Google::Apis::YoutubeV3::Comment] comment_object
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::YoutubeV3::Comment] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::YoutubeV3::Comment]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def insert_comment(part, comment_object = nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:post, 'youtube/v3/comments', options)
          command.request_representation = Google::Apis::YoutubeV3::Comment::Representation
          command.request_object = comment_object
          command.response_representation = Google::Apis::YoutubeV3::Comment::Representation
          command.response_class = Google::Apis::YoutubeV3::Comment
          command.query['part'] = part unless part.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Returns a list of comments that match the API request parameters. This method
        # returns public comments without user authorization, plus the authenticated
        # author's own held comments when authorized. It doesn't return `heldForReview`
        # or `likelySpam` comments to channel owners or moderators; use [`commentThreads.
        # list`](https://developers.google.com/youtube/data/reference/rest/v3/
        # commentThreads/list) with `moderationStatus=heldForReview` instead. For error
        # details, see [comments.list errors](https://developers.google.com/youtube/data/
        # reference/rest/v3/errors#comments_youtube.comments.list). For code examples,
        # see [comments.list code snippets](https://developers.google.com/youtube/data/
        # code_samples/code_snippets?method=comments.list).
        # @param [Array<String>, String] part
        #   Required. The `part` parameter specifies a comma-separated list of `comment`
        #   resource properties that the API response includes. Valid values are `id` and `
        #   snippet`.
        # @param [Array<String>, String] id
        #   Returns the comments with the given IDs. Specify a single comment ID or a
        #   comma-separated list of comment IDs. A request must specify a value for either
        #   `id` or `parentId`, but not both. When using the `id` parameter, specify at
        #   most 50 comment IDs.
        # @param [Fixnum] max_results
        #   The `maxResults` parameter specifies the maximum number of items returned in
        #   the result set. Acceptable values are `1` to `100`, inclusive. The default
        #   value is `20`. This parameter isn't supported when filtering by `id`.
        # @param [String] page_token
        #   The `pageToken` parameter identifies a specific page in the result set to
        #   return. In an API response, the `nextPageToken` property identifies another
        #   page that can be retrieved. This parameter isn't supported when filtering by `
        #   id`.
        # @param [String] parent_id
        #   Returns replies to the specified comment. YouTube supports one level of
        #   replies (replies to top-level comments), though replies to replies may be
        #   supported in the future. A request must specify a value for either `parentId`
        #   or `id`, but not both.
        # @param [String] text_format
        #   The requested text format for the returned comments. Defaults to `html`.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::YoutubeV3::ListCommentsResponse] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::YoutubeV3::ListCommentsResponse]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def list_comments(part, id: nil, max_results: nil, page_token: nil, parent_id: nil, text_format: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'youtube/v3/comments', options)
          command.response_representation = Google::Apis::YoutubeV3::ListCommentsResponse::Representation
          command.response_class = Google::Apis::YoutubeV3::ListCommentsResponse
          command.query['id'] = id unless id.nil?
          command.query['maxResults'] = max_results unless max_results.nil?
          command.query['pageToken'] = page_token unless page_token.nil?
          command.query['parentId'] = parent_id unless parent_id.nil?
          command.query['part'] = part unless part.nil?
          command.query['textFormat'] = text_format unless text_format.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Expresses the caller's opinion that one or more comments should be flagged as
        # spam.
        # @param [Array<String>, String] id
        #   Flags the comments with the given IDs as spam in the caller's opinion.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [NilClass] No result returned for this method
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [void]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def mark_comment_as_spam(id, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:post, 'youtube/v3/comments/markAsSpam', options)
          command.query['id'] = id unless id.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Sets the moderation status of one or more comments. Channel owners and comment
        # managers can set `moderationStatus` to `heldForReview`, `published`, or `
        # rejected`, and can set `banAuthor` to `true`. Channel moderators can set `
        # moderationStatus` only to `heldForReview` or `rejected`, and when setting `
        # banAuthor` to `true`, can't ban channel owners, comment managers, or other
        # moderators. For error details, see [comments.setModerationStatus errors](https:
        # //developers.google.com/youtube/data/reference/rest/v3/errors#comments_youtube.
        # comments.setModerationStatus). For code examples, see [comments.
        # setModerationStatus code snippets](https://developers.google.com/youtube/data/
        # code_samples/code_snippets?method=comments.setModerationStatus).
        # @param [Array<String>, String] id
        #   Required. The `id` parameter specifies a comma-separated list of IDs that
        #   identify the comments whose moderation status is being updated. Specify at
        #   most 50 comment IDs per request.
        # @param [String] moderation_status
        #   Required. Specifies the requested moderation status. Valid values are `
        #   heldForReview`, `published`, and `rejected`. Setting a top-level comment's
        #   moderation status to `rejected` also hides all of its replies. Comments can
        #   have statuses, such as `likelySpam`, that you can't set through this method.
        #   After a comment's moderation status is set to `rejected`, it can't be changed
        #   to `published`.
        # @param [Boolean] ban_author
        #   Sets whether to add the comment's author to the channel's banned users list.
        #   When set to `true`, all future comments from the author are automatically
        #   rejected. The default value is `false`. This parameter is valid only when `
        #   moderationStatus` is set to `rejected`.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [NilClass] No result returned for this method
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [void]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def set_comment_moderation_status(id, moderation_status, ban_author: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:post, 'youtube/v3/comments/setModerationStatus', options)
          command.query['banAuthor'] = ban_author unless ban_author.nil?
          command.query['id'] = id unless id.nil?
          command.query['moderationStatus'] = moderation_status unless moderation_status.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Modifies a comment. Comments on posts are in a pilot phase with access limited
        # to select launch partners (approved Google Cloud projects). Broader public API
        # access is planned for General Availability in 2027. Provide a `comment`
        # resource in the request body with `id` (required), and set `snippet.
        # textOriginal`, `snippet.viewerRating` (`like` or `dislike`), or both. Setting
        # only `snippet.viewerRating` to `none` isn't supported. Editing the text of a
        # GIF comment isn't allowed. For error details, see [comments.update errors](
        # https://developers.google.com/youtube/data/reference/rest/v3/errors#
        # comments_youtube.comments.update). For code examples, see [comments.update
        # code snippets](https://developers.google.com/youtube/data/code_samples/
        # code_snippets?method=comments.update).
        # @param [Array<String>, String] part
        #   Required. The `part` parameter identifies the properties that the API response
        #   includes. You must include at least `snippet` in the parameter value, because
        #   that part contains all of the properties that the API request can update.
        #   Valid values are `id` and `snippet`.
        # @param [Google::Apis::YoutubeV3::Comment] comment_object
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::YoutubeV3::Comment] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::YoutubeV3::Comment]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def update_comment(part, comment_object = nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:put, 'youtube/v3/comments', options)
          command.request_representation = Google::Apis::YoutubeV3::Comment::Representation
          command.request_object = comment_object
          command.response_representation = Google::Apis::YoutubeV3::Comment::Representation
          command.response_class = Google::Apis::YoutubeV3::Comment
          command.query['part'] = part unless part.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Returns a list of application languages that the YouTube website supports.
        # This method doesn't require OAuth 2.0 authorization and doesn't define method-
        # specific errors. For general API errors, see [Error messages](https://
        # developers.google.com/youtube/data/reference/rest/v3/errors#general). For code
        # examples, see [i18nLanguages.list code snippets](https://developers.google.com/
        # youtube/data/code_samples/code_snippets?method=i18nLanguages.list).
        # @param [Array<String>, String] part
        #   Required. Specifies the `i18nLanguage` resource properties that the API
        #   response includes. Set the parameter value to `snippet` (or `id` to omit the `
        #   snippet` object).
        # @param [String] hl
        #   Specifies the language used for text values in the API response. The default
        #   value is `en_US`.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::YoutubeV3::ListI18nLanguagesResponse] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::YoutubeV3::ListI18nLanguagesResponse]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def list_i18n_languages(part, hl: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'youtube/v3/i18nLanguages', options)
          command.response_representation = Google::Apis::YoutubeV3::ListI18nLanguagesResponse::Representation
          command.response_class = Google::Apis::YoutubeV3::ListI18nLanguagesResponse
          command.query['hl'] = hl unless hl.nil?
          command.query['part'] = part unless part.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Returns a list of content regions that the YouTube website supports. This
        # method doesn't require OAuth 2.0 authorization and doesn't define method-
        # specific errors. For general API errors, see [General errors](https://
        # developers.google.com/youtube/data/reference/rest/v3/errors#general). For code
        # examples, see [i18nRegions.list code snippets](https://developers.google.com/
        # youtube/data/code_samples/code_snippets?method=i18nRegions.list).
        # @param [Array<String>, String] part
        #   Required. Specifies the `i18nRegion` resource properties that the API response
        #   includes. Set the parameter value to `snippet` (or `id` to return only region
        #   IDs).
        # @param [String] hl
        #   Specifies the language used for text values in the API response. The default
        #   value is `en_US`.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::YoutubeV3::ListI18nRegionsResponse] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::YoutubeV3::ListI18nRegionsResponse]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def list_i18n_regions(part, hl: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'youtube/v3/i18nRegions', options)
          command.response_representation = Google::Apis::YoutubeV3::ListI18nRegionsResponse::Representation
          command.response_class = Google::Apis::YoutubeV3::ListI18nRegionsResponse
          command.query['hl'] = hl unless hl.nil?
          command.query['part'] = part unless part.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Binds a YouTube broadcast to a stream or removes an existing binding between a
        # broadcast and a stream. A broadcast can bind to only one stream at a time,
        # while a stream can bind to multiple broadcasts. For method-specific error
        # responses, see [liveBroadcasts.bind errors](https://developers.google.com/
        # youtube/data/reference/rest/v3/errors#liveBroadcasts_youtube.liveBroadcasts.
        # bind). For code examples, see [liveBroadcasts.bind code snippets](https://
        # developers.google.com/youtube/data/code_samples/code_snippets?method=
        # liveBroadcasts.bind).
        # @param [String] id
        #   Required. Unique ID of the YouTube live broadcast to bind or unbind.
        # @param [Array<String>, String] part
        #   Required. A comma-separated list of one or more `liveBroadcast` resource
        #   properties that the API response includes. Valid values are `id`, `snippet`, `
        #   contentDetails`, `monetizationDetails`, `status`, and `statistics`.
        # @param [String] on_behalf_of_content_owner
        #   Intended exclusively for YouTube content partners and valid only in an [
        #   authorized request](https://developers.google.com/youtube/data/guides/
        #   authentication). Indicates that the request's authorization credentials
        #   identify a YouTube CMS user acting on behalf of the specified content owner,
        #   allowing partners that manage multiple channels to authenticate once and
        #   access data for linked channels. The CMS account must be linked to the
        #   specified YouTube content owner.
        # @param [String] on_behalf_of_content_owner_channel
        #   Intended exclusively for YouTube content partners and valid only in an [
        #   authorized request](https://developers.google.com/youtube/data/guides/
        #   authentication). Specifies the YouTube channel ID of the channel to act on
        #   behalf of for this broadcast request. Required whenever `
        #   onBehalfOfContentOwner` is set, and usable only in conjunction with that
        #   parameter. The CMS account must be linked to the content owner specified by `
        #   onBehalfOfContentOwner`, and that content owner must link the channel
        #   specified by `onBehalfOfContentOwnerChannel`.
        # @param [String] stream_id
        #   Unique ID of the stream to bind to the broadcast. If omitted, removes any
        #   existing stream binding from the broadcast.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::YoutubeV3::LiveBroadcast] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::YoutubeV3::LiveBroadcast]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def bind_live_broadcast(id, part, on_behalf_of_content_owner: nil, on_behalf_of_content_owner_channel: nil, stream_id: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:post, 'youtube/v3/liveBroadcasts/bind', options)
          command.response_representation = Google::Apis::YoutubeV3::LiveBroadcast::Representation
          command.response_class = Google::Apis::YoutubeV3::LiveBroadcast
          command.query['id'] = id unless id.nil?
          command.query['onBehalfOfContentOwner'] = on_behalf_of_content_owner unless on_behalf_of_content_owner.nil?
          command.query['onBehalfOfContentOwnerChannel'] = on_behalf_of_content_owner_channel unless on_behalf_of_content_owner_channel.nil?
          command.query['part'] = part unless part.nil?
          command.query['streamId'] = stream_id unless stream_id.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Deletes a broadcast. If successful, this method returns an HTTP `204 No
        # Content` response with an empty body. For method-specific error responses, see
        # [liveBroadcasts.delete errors](https://developers.google.com/youtube/data/
        # reference/rest/v3/errors#liveBroadcasts_youtube.liveBroadcasts.delete). For
        # code examples, see [liveBroadcasts.delete code snippets](https://developers.
        # google.com/youtube/data/code_samples/code_snippets?method=liveBroadcasts.
        # delete).
        # @param [String] id
        #   Required. Unique ID of the YouTube live broadcast to delete.
        # @param [String] on_behalf_of_content_owner
        #   Intended exclusively for YouTube content partners and valid only in an [
        #   authorized request](https://developers.google.com/youtube/data/guides/
        #   authentication). Indicates that the request's authorization credentials
        #   identify a YouTube CMS user acting on behalf of the specified content owner,
        #   allowing partners that manage multiple channels to authenticate once and
        #   access data for linked channels. The CMS account must be linked to the
        #   specified YouTube content owner.
        # @param [String] on_behalf_of_content_owner_channel
        #   Intended exclusively for YouTube content partners and valid only in an [
        #   authorized request](https://developers.google.com/youtube/data/guides/
        #   authentication). Specifies the YouTube channel ID of the channel to act on
        #   behalf of for this broadcast request. Required whenever `
        #   onBehalfOfContentOwner` is set, and usable only in conjunction with that
        #   parameter. The CMS account must be linked to the content owner specified by `
        #   onBehalfOfContentOwner`, and that content owner must link the channel
        #   specified by `onBehalfOfContentOwnerChannel`.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [NilClass] No result returned for this method
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [void]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def delete_live_broadcast(id, on_behalf_of_content_owner: nil, on_behalf_of_content_owner_channel: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:delete, 'youtube/v3/liveBroadcasts', options)
          command.query['id'] = id unless id.nil?
          command.query['onBehalfOfContentOwner'] = on_behalf_of_content_owner unless on_behalf_of_content_owner.nil?
          command.query['onBehalfOfContentOwnerChannel'] = on_behalf_of_content_owner_channel unless on_behalf_of_content_owner_channel.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Creates a broadcast. In the `LiveBroadcast` request body, specify values for
        # the required properties `snippet.title`, `snippet.scheduledStartTime`, and `
        # status.privacyStatus`. You can also set `snippet.description`, `snippet.
        # categoryId`, `snippet.scheduledEndTime`, `status.selfDeclaredMadeForKids`, and
        # writable `contentDetails` properties. Omitted optional properties are assigned
        # default values (for example, `contentDetails.enableEmbed`, `contentDetails.
        # enableDvr`, and `contentDetails.recordFromStart` default to `true`, while `
        # contentDetails.enableAutoStart` and `contentDetails.enableAutoStop` default to
        # `false`). For method-specific error responses, see [liveBroadcasts.insert
        # errors](https://developers.google.com/youtube/data/reference/rest/v3/errors#
        # liveBroadcasts_youtube.liveBroadcasts.insert). For code examples, see [
        # liveBroadcasts.insert code snippets](https://developers.google.com/youtube/
        # data/code_samples/code_snippets?method=liveBroadcasts.insert).
        # @param [Array<String>, String] part
        #   Required. Identifies the properties that the write operation sets as well as
        #   the properties that the API response includes. Settable parts are `
        #   contentDetails`, `snippet`, and `status`. Response parts are `contentDetails`,
        #   `id`, `monetizationDetails`, `snippet`, `statistics`, and `status`.
        # @param [Google::Apis::YoutubeV3::LiveBroadcast] live_broadcast_object
        # @param [String] on_behalf_of_content_owner
        #   Intended exclusively for YouTube content partners and valid only in an [
        #   authorized request](https://developers.google.com/youtube/data/guides/
        #   authentication). Indicates that the request's authorization credentials
        #   identify a YouTube CMS user acting on behalf of the specified content owner,
        #   allowing partners that manage multiple channels to authenticate once and
        #   access data for linked channels. The CMS account must be linked to the
        #   specified YouTube content owner.
        # @param [String] on_behalf_of_content_owner_channel
        #   Intended exclusively for YouTube content partners and valid only in an [
        #   authorized request](https://developers.google.com/youtube/data/guides/
        #   authentication). Specifies the YouTube channel ID of the channel to act on
        #   behalf of for this broadcast request. Required whenever `
        #   onBehalfOfContentOwner` is set, and usable only in conjunction with that
        #   parameter. The CMS account must be linked to the content owner specified by `
        #   onBehalfOfContentOwner`, and that content owner must link the channel
        #   specified by `onBehalfOfContentOwnerChannel`.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::YoutubeV3::LiveBroadcast] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::YoutubeV3::LiveBroadcast]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def insert_live_broadcast(part, live_broadcast_object = nil, on_behalf_of_content_owner: nil, on_behalf_of_content_owner_channel: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:post, 'youtube/v3/liveBroadcasts', options)
          command.request_representation = Google::Apis::YoutubeV3::LiveBroadcast::Representation
          command.request_object = live_broadcast_object
          command.response_representation = Google::Apis::YoutubeV3::LiveBroadcast::Representation
          command.response_class = Google::Apis::YoutubeV3::LiveBroadcast
          command.query['onBehalfOfContentOwner'] = on_behalf_of_content_owner unless on_behalf_of_content_owner.nil?
          command.query['onBehalfOfContentOwnerChannel'] = on_behalf_of_content_owner_channel unless on_behalf_of_content_owner_channel.nil?
          command.query['part'] = part unless part.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Inserts an ad cuepoint into a broadcast, replacing the Content-Owner-only [`
        # liveCuepoints.insert`](https://developers.google.com/youtube/partner/reference/
        # rest/v1/liveCuepoints/insert) method without requiring Content Owner
        # authorization. In the `Cuepoint` request body, `cueType` is required (`
        # cueTypeAd`), and `durationSecs`, `insertionOffsetTimeMs`, and `walltimeMs` are
        # optional (`insertionOffsetTimeMs` and `walltimeMs` are mutually exclusive).
        # For method-specific error responses, see [liveBroadcasts.insertCuepoint errors]
        # (https://developers.google.com/youtube/data/reference/rest/v3/errors#
        # liveBroadcasts_youtube.liveBroadcasts.insertCuepoint).
        # @param [Google::Apis::YoutubeV3::Cuepoint] cuepoint_object
        # @param [String] id
        #   Required. Unique ID of the broadcast into which the cuepoint is inserted.
        # @param [String] on_behalf_of_content_owner
        #   Intended exclusively for YouTube content partners and valid only in an [
        #   authorized request](https://developers.google.com/youtube/data/guides/
        #   authentication). Indicates that the request's authorization credentials
        #   identify a YouTube CMS user acting on behalf of the specified content owner,
        #   allowing partners that manage multiple channels to authenticate once and
        #   access data for linked channels. The CMS account must be linked to the
        #   specified YouTube content owner.
        # @param [String] on_behalf_of_content_owner_channel
        #   Intended exclusively for YouTube content partners and valid only in an [
        #   authorized request](https://developers.google.com/youtube/data/guides/
        #   authentication). Specifies the YouTube channel ID of the channel to act on
        #   behalf of for this broadcast request. Required whenever `
        #   onBehalfOfContentOwner` is set, and usable only in conjunction with that
        #   parameter. The CMS account must be linked to the content owner specified by `
        #   onBehalfOfContentOwner`, and that content owner must link the channel
        #   specified by `onBehalfOfContentOwnerChannel`.
        # @param [Array<String>, String] part
        #   The *part* parameter specifies a comma-separated list of one or more
        #   liveBroadcast resource properties that the API response will include. The part
        #   names that you can include in the parameter value are id, snippet,
        #   contentDetails, and status.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::YoutubeV3::Cuepoint] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::YoutubeV3::Cuepoint]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def insert_live_broadcast_cuepoint(cuepoint_object = nil, id: nil, on_behalf_of_content_owner: nil, on_behalf_of_content_owner_channel: nil, part: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:post, 'youtube/v3/liveBroadcasts/cuepoint', options)
          command.request_representation = Google::Apis::YoutubeV3::Cuepoint::Representation
          command.request_object = cuepoint_object
          command.response_representation = Google::Apis::YoutubeV3::Cuepoint::Representation
          command.response_class = Google::Apis::YoutubeV3::Cuepoint
          command.query['id'] = id unless id.nil?
          command.query['onBehalfOfContentOwner'] = on_behalf_of_content_owner unless on_behalf_of_content_owner.nil?
          command.query['onBehalfOfContentOwnerChannel'] = on_behalf_of_content_owner_channel unless on_behalf_of_content_owner_channel.nil?
          command.query['part'] = part unless part.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Returns a list of YouTube broadcasts that match the API request parameters.
        # For method-specific error responses, see [liveBroadcasts.list errors](https://
        # developers.google.com/youtube/data/reference/rest/v3/errors#
        # liveBroadcasts_youtube.liveBroadcasts.list). For code examples, see [
        # liveBroadcasts.list code snippets](https://developers.google.com/youtube/data/
        # code_samples/code_snippets?method=liveBroadcasts.list).
        # @param [Array<String>, String] part
        #   Required. A comma-separated list of one or more `liveBroadcast` resource
        #   properties that the API response includes. Valid values are `id`, `snippet`, `
        #   contentDetails`, `monetizationDetails`, `status`, and `statistics`.
        # @param [String] broadcast_status
        #   Filters results to broadcasts with the specified status. You must specify
        #   exactly one filter parameter per request (`broadcastStatus`, `id`, or `mine`).
        #   Valid values are `active` (live broadcasts), `all` (all broadcasts), `
        #   completed` (ended broadcasts), and `upcoming` (broadcasts that haven't started)
        #   .
        # @param [String] broadcast_type
        #   Filters results to broadcasts of the specified type. The default value is `
        #   event`. Valid values are `all` (behaves identically to `event`), `event` (
        #   event broadcasts), and `persistent` (returns empty results because the Stream
        #   Now workflow is deprecated).
        # @param [Array<String>, String] id
        #   A comma-separated list of YouTube broadcast IDs to retrieve. You must specify
        #   exactly one filter parameter per request (`broadcastStatus`, `id`, or `mine`).
        # @param [Fixnum] max_results
        #   The maximum number of items that should be returned in the result set.
        #   Acceptable values are `0` to `50`, inclusive. The default value is `5`.
        #   Applies only to `broadcastStatus` and `mine` queries; `id` lookups return all
        #   matching broadcasts without capping or pagination.
        # @param [Boolean] mine
        #   Set to `true` to retrieve only broadcasts owned by the authenticated user. You
        #   must specify exactly one filter parameter per request (`broadcastStatus`, `id`,
        #   or `mine`).
        # @param [String] on_behalf_of_content_owner
        #   Intended exclusively for YouTube content partners and valid only in an [
        #   authorized request](https://developers.google.com/youtube/data/guides/
        #   authentication). Indicates that the request's authorization credentials
        #   identify a YouTube CMS user acting on behalf of the specified content owner,
        #   allowing partners that manage multiple channels to authenticate once and
        #   access data for linked channels. The CMS account must be linked to the
        #   specified YouTube content owner.
        # @param [String] on_behalf_of_content_owner_channel
        #   Intended exclusively for YouTube content partners and valid only in an [
        #   authorized request](https://developers.google.com/youtube/data/guides/
        #   authentication). Specifies the YouTube channel ID of the channel to act on
        #   behalf of for this broadcast request. Required whenever `
        #   onBehalfOfContentOwner` is set, and usable only in conjunction with that
        #   parameter. The CMS account must be linked to the content owner specified by `
        #   onBehalfOfContentOwner`, and that content owner must link the channel
        #   specified by `onBehalfOfContentOwnerChannel`.
        # @param [String] page_token
        #   Identifies a specific page in the result set that should be returned. In an
        #   API response, the `nextPageToken` and `prevPageToken` properties identify
        #   other pages that can be retrieved. Applies only to `broadcastStatus` and `mine`
        #   queries; `id` lookups return all matching broadcasts without pagination.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::YoutubeV3::ListLiveBroadcastsResponse] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::YoutubeV3::ListLiveBroadcastsResponse]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def list_live_broadcasts(part, broadcast_status: nil, broadcast_type: nil, id: nil, max_results: nil, mine: nil, on_behalf_of_content_owner: nil, on_behalf_of_content_owner_channel: nil, page_token: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'youtube/v3/liveBroadcasts', options)
          command.response_representation = Google::Apis::YoutubeV3::ListLiveBroadcastsResponse::Representation
          command.response_class = Google::Apis::YoutubeV3::ListLiveBroadcastsResponse
          command.query['broadcastStatus'] = broadcast_status unless broadcast_status.nil?
          command.query['broadcastType'] = broadcast_type unless broadcast_type.nil?
          command.query['id'] = id unless id.nil?
          command.query['maxResults'] = max_results unless max_results.nil?
          command.query['mine'] = mine unless mine.nil?
          command.query['onBehalfOfContentOwner'] = on_behalf_of_content_owner unless on_behalf_of_content_owner.nil?
          command.query['onBehalfOfContentOwnerChannel'] = on_behalf_of_content_owner_channel unless on_behalf_of_content_owner_channel.nil?
          command.query['pageToken'] = page_token unless page_token.nil?
          command.query['part'] = part unless part.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Changes the status of a YouTube live broadcast and initiates any processes
        # associated with the new status. Verify that the bound stream's [`status.
        # streamStatus`](https://developers.google.com/youtube/data/reference/rest/v3/
        # liveStreams#LiveStream.FIELDS.status) property is `active` before moving a
        # broadcast to the `testing` or `live` state. For method-specific error
        # responses, see [liveBroadcasts.transition errors](https://developers.google.
        # com/youtube/data/reference/rest/v3/errors#liveBroadcasts_youtube.
        # liveBroadcasts.transition). For code examples, see [liveBroadcasts.transition
        # code snippets](https://developers.google.com/youtube/data/code_samples/
        # code_snippets?method=liveBroadcasts.transition).
        # @param [String] broadcast_status
        #   Required. The status to assign to the broadcast. Valid values are `complete` (
        #   the broadcast is over and YouTube stops transmitting video), `live` (the
        #   broadcast is visible to its audience), and `testing` (start testing the
        #   broadcast; YouTube transmits video to the monitor stream, valid only when `
        #   contentDetails.monitorStream.enableMonitorStream` is `true`). Before changing
        #   status to `testing` or `live`, verify that the bound stream's `status.
        #   streamStatus` is `active`.
        # @param [String] id
        #   Required. Unique ID of the broadcast whose status you are changing.
        # @param [Array<String>, String] part
        #   Required. A comma-separated list of one or more `liveBroadcast` resource
        #   properties that the API response includes. Valid values are `id`, `snippet`, `
        #   contentDetails`, `monetizationDetails`, `status`, and `statistics`.
        # @param [String] on_behalf_of_content_owner
        #   Intended exclusively for YouTube content partners and valid only in an [
        #   authorized request](https://developers.google.com/youtube/data/guides/
        #   authentication). Indicates that the request's authorization credentials
        #   identify a YouTube CMS user acting on behalf of the specified content owner,
        #   allowing partners that manage multiple channels to authenticate once and
        #   access data for linked channels. The CMS account must be linked to the
        #   specified YouTube content owner.
        # @param [String] on_behalf_of_content_owner_channel
        #   Intended exclusively for YouTube content partners and valid only in an [
        #   authorized request](https://developers.google.com/youtube/data/guides/
        #   authentication). Specifies the YouTube channel ID of the channel to act on
        #   behalf of for this broadcast request. Required whenever `
        #   onBehalfOfContentOwner` is set, and usable only in conjunction with that
        #   parameter. The CMS account must be linked to the content owner specified by `
        #   onBehalfOfContentOwner`, and that content owner must link the channel
        #   specified by `onBehalfOfContentOwnerChannel`.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::YoutubeV3::LiveBroadcast] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::YoutubeV3::LiveBroadcast]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def transition_live_broadcast(broadcast_status, id, part, on_behalf_of_content_owner: nil, on_behalf_of_content_owner_channel: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:post, 'youtube/v3/liveBroadcasts/transition', options)
          command.response_representation = Google::Apis::YoutubeV3::LiveBroadcast::Representation
          command.response_class = Google::Apis::YoutubeV3::LiveBroadcast
          command.query['broadcastStatus'] = broadcast_status unless broadcast_status.nil?
          command.query['id'] = id unless id.nil?
          command.query['onBehalfOfContentOwner'] = on_behalf_of_content_owner unless on_behalf_of_content_owner.nil?
          command.query['onBehalfOfContentOwnerChannel'] = on_behalf_of_content_owner_channel unless on_behalf_of_content_owner_channel.nil?
          command.query['part'] = part unless part.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Updates a broadcast. In the `LiveBroadcast` request body, specify `id` to
        # identify the broadcast. Other property behavior depends on the `part`
        # parameter: * `snippet`: Requires `snippet.scheduledStartTime`; omitted `title`,
        # `description`, `categoryId`, and `scheduledEndTime` values preserve their
        # existing values. * `status`: Omitting `status.privacyStatus` preserves its
        # existing value. You can't modify `status.selfDeclaredMadeForKids` in an update.
        # * `contentDetails`: Requires `monitorStream.enableMonitorStream` (and `
        # monitorStream.broadcastStreamDelayMs` when `enableMonitorStream` is `true`).
        # Omitting `enableClosedCaptions` and `closedCaptionsType` disables captions
        # before testing; once `testing` or `live` starts, omitting them fails if
        # captions are enabled on the broadcast and succeeds if captions are already
        # disabled. `360` broadcasts must resend `projection: "360"` after testing
        # starts. Omitted `enableEmbed`, `enableDvr`, `recordFromStart`, `
        # enableAutoStart`, `enableAutoStop`, `latencyPreference`, and `
        # availabilityConfig` values preserve their existing values. * `
        # monetizationDetails`: Available for YouTube Partner Program (YPP) channels;
        # requires `adsMonetizationStatus` (and `cuepointSchedule` with `enabled` when `
        # adsMonetizationStatus` is `on`), except for pause-only updates specifying only
        # `cuepointSchedule.pauseAdsUntil`. For method-specific error responses, see [
        # liveBroadcasts.update errors](https://developers.google.com/youtube/data/
        # reference/rest/v3/errors#liveBroadcasts_youtube.liveBroadcasts.update). For
        # code examples, see [liveBroadcasts.update code snippets](https://developers.
        # google.com/youtube/data/code_samples/code_snippets?method=liveBroadcasts.
        # update).
        # @param [Array<String>, String] part
        #   Required. Identifies the properties that the write operation sets as well as
        #   the properties that the API response includes. Settable parts are `
        #   contentDetails`, `monetizationDetails`, `snippet`, and `status`. Response
        #   parts are `contentDetails`, `id`, `monetizationDetails`, `snippet`, `
        #   statistics`, and `status`. Properties omitted from a specified writable part
        #   generally keep their existing values, except that omitting `snippet.
        #   scheduledStartTime` fails, omitting `contentDetails.monitorStream.
        #   enableMonitorStream` (or `broadcastStreamDelayMs` when the monitor stream is
        #   enabled) fails, and omitting closed-caption settings disables captions before
        #   testing.
        # @param [Google::Apis::YoutubeV3::LiveBroadcast] live_broadcast_object
        # @param [String] on_behalf_of_content_owner
        #   Intended exclusively for YouTube content partners and valid only in an [
        #   authorized request](https://developers.google.com/youtube/data/guides/
        #   authentication). Indicates that the request's authorization credentials
        #   identify a YouTube CMS user acting on behalf of the specified content owner,
        #   allowing partners that manage multiple channels to authenticate once and
        #   access data for linked channels. The CMS account must be linked to the
        #   specified YouTube content owner.
        # @param [String] on_behalf_of_content_owner_channel
        #   Intended exclusively for YouTube content partners and valid only in an [
        #   authorized request](https://developers.google.com/youtube/data/guides/
        #   authentication). Specifies the YouTube channel ID of the channel to act on
        #   behalf of for this broadcast request. Required whenever `
        #   onBehalfOfContentOwner` is set, and usable only in conjunction with that
        #   parameter. The CMS account must be linked to the content owner specified by `
        #   onBehalfOfContentOwner`, and that content owner must link the channel
        #   specified by `onBehalfOfContentOwnerChannel`.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::YoutubeV3::LiveBroadcast] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::YoutubeV3::LiveBroadcast]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def update_live_broadcast(part, live_broadcast_object = nil, on_behalf_of_content_owner: nil, on_behalf_of_content_owner_channel: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:put, 'youtube/v3/liveBroadcasts', options)
          command.request_representation = Google::Apis::YoutubeV3::LiveBroadcast::Representation
          command.request_object = live_broadcast_object
          command.response_representation = Google::Apis::YoutubeV3::LiveBroadcast::Representation
          command.response_class = Google::Apis::YoutubeV3::LiveBroadcast
          command.query['onBehalfOfContentOwner'] = on_behalf_of_content_owner unless on_behalf_of_content_owner.nil?
          command.query['onBehalfOfContentOwnerChannel'] = on_behalf_of_content_owner_channel unless on_behalf_of_content_owner_channel.nil?
          command.query['part'] = part unless part.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Removes a permanent ban that prevents a specific user from contributing to a
        # live chat, enabling the user to rejoin the chat. The API request must be
        # authorized by the channel owner or a moderator of the live chat associated
        # with the ban. Temporary bans can't be removed with this method. If the
        # specified user isn't banned, the method succeeds with an HTTP `204 No Content`
        # status code. For method-specific error responses, see [liveChatBans.delete
        # errors](https://developers.google.com/youtube/data/reference/rest/v3/errors#
        # liveChatBans_youtube.liveChatBans.delete). For code examples, see [
        # liveChatBans.delete code snippets](https://developers.google.com/youtube/data/
        # code_samples/code_snippets?method=liveChatBans.delete).
        # @param [String] id
        #   Required. Identifies the permanent chat ban to remove. The value uniquely
        #   identifies both the ban and the chat (use the `id` returned by `liveChatBans.
        #   insert` for a permanent ban).
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [NilClass] No result returned for this method
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [void]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def delete_live_chat_ban(id, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:delete, 'youtube/v3/liveChat/bans', options)
          command.query['id'] = id unless id.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Bans a specific user from participating in a live chat. The API request must
        # be authorized by the channel owner or a moderator of the live chat associated
        # with the ban. Standard moderators can't ban the channel owner, themselves, or
        # any other moderator. Managing moderators can issue `temporary` (but not `
        # permanent`) bans against standard moderators, and can't ban the channel owner,
        # themselves, or another managing moderator. In the `liveChatBan` request body,
        # specify values for `snippet.liveChatId`, `snippet.type` (`permanent` or `
        # temporary`), and `snippet.bannedUserDetails.channelId`. You can optionally set
        # `snippet.banDurationSeconds` for `temporary` bans (defaults to `300`, maximum `
        # 86400`). For method-specific error responses, see [liveChatBans.insert errors](
        # https://developers.google.com/youtube/data/reference/rest/v3/errors#
        # liveChatBans_youtube.liveChatBans.insert). For code examples, see [
        # liveChatBans.insert code snippets](https://developers.google.com/youtube/data/
        # code_samples/code_snippets?method=liveChatBans.insert).
        # @param [Array<String>, String] part
        #   Required. Serves two purposes in this operation: identifies the properties
        #   that the write operation sets and the properties that the API response returns.
        #   Set the parameter value to `snippet`.
        # @param [Google::Apis::YoutubeV3::LiveChatBan] live_chat_ban_object
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::YoutubeV3::LiveChatBan] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::YoutubeV3::LiveChatBan]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def insert_live_chat_ban(part, live_chat_ban_object = nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:post, 'youtube/v3/liveChat/bans', options)
          command.request_representation = Google::Apis::YoutubeV3::LiveChatBan::Representation
          command.request_object = live_chat_ban_object
          command.response_representation = Google::Apis::YoutubeV3::LiveChatBan::Representation
          command.response_class = Google::Apis::YoutubeV3::LiveChatBan
          command.query['part'] = part unless part.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Deletes a chat message. The request must be authorized by the channel owner, a
        # moderator of the live chat, or the author of the message. Poll messages can't
        # be deleted with this method; use [liveChatMessages.transition](https://
        # developers.google.com/youtube/data/reference/rest/v3/liveChatMessages/
        # transition) to close an active poll. If successful, this method returns an
        # HTTP `204` (`No Content`) response. For method-specific error responses, see [
        # liveChatMessages.delete errors](https://developers.google.com/youtube/data/
        # reference/rest/v3/errors#liveChatMessages_youtube.liveChatMessages.delete).
        # For code examples, see [liveChatMessages.delete code snippets](https://
        # developers.google.com/youtube/data/code_samples/code_snippets?method=
        # liveChatMessages.delete).
        # @param [String] id
        #   Required. Specifies the YouTube live chat message ID of the resource to delete.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [NilClass] No result returned for this method
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [void]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def delete_live_chat_message(id, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:delete, 'youtube/v3/liveChat/messages', options)
          command.query['id'] = id unless id.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Adds a text message or a poll to a live chat. Provide a `liveChatMessage`
        # resource in the request body with these required properties: * `snippet.
        # liveChatId`: The live chat ID for the target broadcast. * `snippet.type`:
        # Either `textMessageEvent` or `pollEvent`. * For `textMessageEvent`, include `
        # snippet.textMessageDetails.messageText`. * For `pollEvent` (requires channel
        # owner or content manager authorization, with at most one active poll per chat),
        # include `snippet.pollDetails.metadata` with: * `questionText`: Poll question
        # text (up to 100 characters). * `options`: Between 2 and 4 items displayed in
        # the order listed, each setting `optionText` (up to 35 characters). Do not set `
        # tally` or `snippet.pollDetails.status`. For method-specific error responses,
        # see [liveChatMessages.insert errors](https://developers.google.com/youtube/
        # data/reference/rest/v3/errors#liveChatMessages_youtube.liveChatMessages.insert)
        # . For code examples, see [liveChatMessages.insert code snippets](https://
        # developers.google.com/youtube/data/code_samples/code_snippets?method=
        # liveChatMessages.insert).
        # @param [Array<String>, String] part
        #   Required. Specifies the properties that the write operation sets and the
        #   resource parts that the API response includes. This parameter must include `
        #   snippet`, and can also include `id` and `authorDetails`.
        # @param [Google::Apis::YoutubeV3::LiveChatMessage] live_chat_message_object
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::YoutubeV3::LiveChatMessage] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::YoutubeV3::LiveChatMessage]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def insert_live_chat_message(part, live_chat_message_object = nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:post, 'youtube/v3/liveChat/messages', options)
          command.request_representation = Google::Apis::YoutubeV3::LiveChatMessage::Representation
          command.request_object = live_chat_message_object
          command.response_representation = Google::Apis::YoutubeV3::LiveChatMessage::Representation
          command.response_class = Google::Apis::YoutubeV3::LiveChatMessage
          command.query['part'] = part unless part.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Lists live chat messages for a specific chat. To reduce polling and avoid
        # exceeding your quota, use [liveChatMessages.streamList](https://developers.
        # google.com/youtube/data/reference/rest/v3/liveChatMessages/streamList) to
        # receive new messages pushed from the server as they become available. On your
        # first request, the API returns recent chat history ordered from oldest to
        # newest. Use `nextPageToken` from the response as the `pageToken` parameter in
        # your next request to retrieve subsequent messages after waiting at least `
        # pollingIntervalMillis` milliseconds. Public live chats can be read with an API
        # key or OAuth 2.0 authorization. Private, members-only, or paygated live chats,
        # and viewing active poll tallies as the channel owner or a voter, require OAuth
        # 2.0 authorization. For method-specific error responses, see [liveChatMessages.
        # list errors](https://developers.google.com/youtube/data/reference/rest/v3/
        # errors#liveChatMessages_youtube.liveChatMessages.list). For code examples, see
        # [liveChatMessages.list code snippets](https://developers.google.com/youtube/
        # data/code_samples/code_snippets?method=liveChatMessages.list).
        # @param [String] live_chat_id
        #   Required. The ID of the live chat for which messages should be returned. The
        #   live chat ID associated with a broadcast is returned in the [liveBroadcast](
        #   https://developers.google.com/youtube/data/reference/rest/v3/liveBroadcasts#
        #   LiveBroadcast) resource's `snippet.liveChatId` property or the [video](https://
        #   developers.google.com/youtube/data/reference/rest/v3/videos#Video.FIELDS.
        #   live_streaming_details) resource's `liveStreamingDetails.activeLiveChatId`
        #   property.
        # @param [Array<String>, String] part
        #   Required. Specifies a comma-separated list of `liveChatMessage` resource parts
        #   that the API response includes. Supported values are `id`, `snippet`, and `
        #   authorDetails`.
        # @param [String] hl
        #   Specifies the localization language in which system messages, Super Sticker
        #   and gift text, and currency display strings are returned. For example, English
        #   (`en-US`, the default) formats currency as `$1.50`, whereas French (`fr`)
        #   formats it as `1,50 $`. The value must be a language code returned by [
        #   i18nLanguages.list](https://developers.google.com/youtube/data/reference/rest/
        #   v3/i18nLanguages/list).
        # @param [Fixnum] max_results
        #   Specifies the maximum number of items returned in the result set. Acceptable
        #   values are `200` to `2000`, inclusive (enforced on `liveChatMessages.list`),
        #   and the default value is `500`. On `liveChatMessages.streamList`, this caps
        #   each streamed response batch. An initial request made without a `pageToken`
        #   returns only the most recent messages (up to 75 messages plus ticker and gift
        #   events, which can be fewer than `maxResults`) and doesn't retrieve older
        #   messages.
        # @param [String] page_token
        #   Identifies a specific page in the result set to retrieve. Pass the `
        #   nextPageToken` property from a previous response to fetch subsequent messages,
        #   or to reopen `liveChatMessages.streamList` in a loop after the server closes
        #   the stream or your client disconnects.
        # @param [Fixnum] profile_image_size
        #   Specifies the square dimensions, in pixels, of user profile images returned in
        #   `authorDetails.profileImageUrl`. Acceptable values are `16` to `720`,
        #   inclusive. The default value is `88` (88px by 88px); out-of-range values on `
        #   liveChatMessages.streamList` fall back to `88`.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::YoutubeV3::LiveChatMessageListResponse] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::YoutubeV3::LiveChatMessageListResponse]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def list_live_chat_messages(live_chat_id, part, hl: nil, max_results: nil, page_token: nil, profile_image_size: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'youtube/v3/liveChat/messages', options)
          command.response_representation = Google::Apis::YoutubeV3::LiveChatMessageListResponse::Representation
          command.response_class = Google::Apis::YoutubeV3::LiveChatMessageListResponse
          command.query['hl'] = hl unless hl.nil?
          command.query['liveChatId'] = live_chat_id unless live_chat_id.nil?
          command.query['maxResults'] = max_results unless max_results.nil?
          command.query['pageToken'] = page_token unless page_token.nil?
          command.query['part'] = part unless part.nil?
          command.query['profileImageSize'] = profile_image_size unless profile_image_size.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Transitions the status of a live chat poll message to close an active poll.
        # Setting `status` to `closed` ends an active poll and returns the final results
        # when `part` includes `snippet`. Before calling this method, confirm that `
        # snippet.pollDetails.status` is `active`. The request must be authorized by the
        # channel owner or content manager. For method-specific error responses, see [
        # liveChatMessages.transition errors](https://developers.google.com/youtube/data/
        # reference/rest/v3/errors#liveChatMessages_youtube.liveChatMessages.transition).
        # @param [String] id
        #   Required. The ID that uniquely identifies the chat message event to transition.
        # @param [String] status
        #   Required. The target status for the chat message event. You can only
        #   transition to `closed` (ending the poll), and the poll's `snippet.pollDetails.
        #   status` must be `active`.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::YoutubeV3::LiveChatMessage] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::YoutubeV3::LiveChatMessage]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def transition_live_chat_message(id: nil, status: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:post, 'youtube/v3/liveChat/messages/transition', options)
          command.response_representation = Google::Apis::YoutubeV3::LiveChatMessage::Representation
          command.response_class = Google::Apis::YoutubeV3::LiveChatMessage
          command.query['id'] = id unless id.nil?
          command.query['status'] = status unless status.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Removes a moderator from a live chat. Removal applies to all live chats on the
        # channel that owns the live chat. Requests must be authorized by the owner of
        # the live chat's channel or a user with channel-level comment management
        # permissions (such as a YouTube Studio Manager or Editor). This method removes
        # either a standard or managing moderator, and succeeds with HTTP 204 if the
        # target user is already not a moderator. For method-specific error responses,
        # see [liveChatModerators.delete errors](https://developers.google.com/youtube/
        # data/reference/rest/v3/errors#liveChatModerators_youtube.liveChatModerators.
        # delete). For code examples, see [liveChatModerators.delete code snippets](
        # https://developers.google.com/youtube/data/code_samples/code_snippets?method=
        # liveChatModerators.delete).
        # @param [String] id
        #   Required. Identifies the chat moderator to remove. The value uniquely
        #   identifies both the moderator and the live chat, as returned by `
        #   liveChatModerators.list` or `liveChatModerators.insert`.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [NilClass] No result returned for this method
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [void]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def delete_live_chat_moderator(id, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:delete, 'youtube/v3/liveChat/moderators', options)
          command.query['id'] = id unless id.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Adds a standard moderator to a live chat. The moderator role applies to all
        # live chats on the channel that owns the live chat. Requests must be authorized
        # by the owner of the live chat's channel or a user with channel-level comment
        # management permissions (such as a YouTube Studio Manager or Editor). In the
        # request body, provide a `liveChatModerator` resource with values for the
        # following required properties: * `snippet.liveChatId` * `snippet.
        # moderatorDetails.channelId` Adding a user who is already a standard or
        # managing moderator succeeds without changing their role and returns the
        # moderator resource. For method-specific error responses, see [
        # liveChatModerators.insert errors](https://developers.google.com/youtube/data/
        # reference/rest/v3/errors#liveChatModerators_youtube.liveChatModerators.insert).
        # For code examples, see [liveChatModerators.insert code snippets](https://
        # developers.google.com/youtube/data/code_samples/code_snippets?method=
        # liveChatModerators.insert).
        # @param [Array<String>, String] part
        #   Required. The *part* parameter serves two purposes in this operation. It
        #   identifies the properties that the write operation will set as well as the
        #   properties that the API response returns. Set the parameter value to snippet .
        # @param [Google::Apis::YoutubeV3::LiveChatModerator] live_chat_moderator_object
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::YoutubeV3::LiveChatModerator] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::YoutubeV3::LiveChatModerator]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def insert_live_chat_moderator(part, live_chat_moderator_object = nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:post, 'youtube/v3/liveChat/moderators', options)
          command.request_representation = Google::Apis::YoutubeV3::LiveChatModerator::Representation
          command.request_object = live_chat_moderator_object
          command.response_representation = Google::Apis::YoutubeV3::LiveChatModerator::Representation
          command.response_class = Google::Apis::YoutubeV3::LiveChatModerator
          command.query['part'] = part unless part.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Lists standard moderators for a live chat. Requests must be authorized by the
        # owner of the live chat's channel or a user with channel-level comment
        # management permissions (such as a YouTube Studio Manager or Editor). Managing
        # moderators and inactive channels are omitted from results. For method-specific
        # error responses, see [liveChatModerators.list errors](https://developers.
        # google.com/youtube/data/reference/rest/v3/errors#liveChatModerators_youtube.
        # liveChatModerators.list). For code examples, see [liveChatModerators.list code
        # snippets](https://developers.google.com/youtube/data/code_samples/
        # code_snippets?method=liveChatModerators.list).
        # @param [String] live_chat_id
        #   Required. Specifies the YouTube live chat for which the API returns moderators.
        #   The live chat ID associated with a broadcast is returned in the [
        #   liveBroadcast](https://developers.google.com/youtube/data/reference/rest/v3/
        #   liveBroadcasts#LiveBroadcast) resource's `snippet.liveChatId` property.
        # @param [Array<String>, String] part
        #   Required. The *part* parameter specifies the liveChatModerator resource parts
        #   that the API response will include. Supported values are id and snippet.
        # @param [Fixnum] max_results
        #   Specifies the maximum number of items returned in the result set. Acceptable
        #   values are `0` to `50`, inclusive. The default value is `5`.
        # @param [String] page_token
        #   The *pageToken* parameter identifies a specific page in the result set that
        #   should be returned. In an API response, the nextPageToken and prevPageToken
        #   properties identify other pages that could be retrieved.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::YoutubeV3::LiveChatModeratorListResponse] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::YoutubeV3::LiveChatModeratorListResponse]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def list_live_chat_moderators(live_chat_id, part, max_results: nil, page_token: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'youtube/v3/liveChat/moderators', options)
          command.response_representation = Google::Apis::YoutubeV3::LiveChatModeratorListResponse::Representation
          command.response_class = Google::Apis::YoutubeV3::LiveChatModeratorListResponse
          command.query['liveChatId'] = live_chat_id unless live_chat_id.nil?
          command.query['maxResults'] = max_results unless max_results.nil?
          command.query['pageToken'] = page_token unless page_token.nil?
          command.query['part'] = part unless part.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Deletes a video stream. A stream can't be deleted if it is bound to an active,
        # pre-live, or persistent broadcast. For method-specific error responses, see [
        # liveStreams.delete errors](https://developers.google.com/youtube/data/
        # reference/rest/v3/errors#liveStreams_youtube.liveStreams.delete). For code
        # examples, see [liveStreams.delete code snippets](https://developers.google.com/
        # youtube/data/code_samples/code_snippets?method=liveStreams.delete).
        # @param [String] id
        #   Required. Specifies the YouTube live stream ID for the resource to delete.
        # @param [String] on_behalf_of_content_owner
        #   This parameter is intended exclusively for YouTube content partners. Indicates
        #   that the request's authorization credentials identify a YouTube CMS user who
        #   is acting on behalf of the content owner specified in the parameter value.
        #   This parameter is intended for YouTube content partners that own and manage
        #   many different YouTube channels. It allows content owners to authenticate once
        #   and get access to all their video and channel data, without having to provide
        #   authentication credentials for each individual channel. The CMS account that
        #   the user authenticates with must be linked to the specified YouTube content
        #   owner. To target a channel managed by the content owner, also specify `
        #   onBehalfOfContentOwnerChannel`; without it, the request targets the
        #   authenticated user's own channel.
        # @param [String] on_behalf_of_content_owner_channel
        #   This parameter can only be used in a properly [authorized request](https://
        #   developers.google.com/youtube/data/guides/authentication), and is intended
        #   exclusively for YouTube content partners. Specifies the YouTube channel ID of
        #   the managed channel for the live stream request. Specify this parameter
        #   together with `onBehalfOfContentOwner` to target a channel managed by the
        #   content owner. This parameter can only be used with `onBehalfOfContentOwner`,
        #   the authenticating CMS account must be linked to that content owner, and the
        #   specified channel must be linked to that content owner. This parameter allows
        #   content owners to authenticate once and perform actions on behalf of the
        #   specified channel without providing authentication credentials for each
        #   separate channel.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [NilClass] No result returned for this method
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [void]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def delete_live_stream(id, on_behalf_of_content_owner: nil, on_behalf_of_content_owner_channel: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:delete, 'youtube/v3/liveStreams', options)
          command.query['id'] = id unless id.nil?
          command.query['onBehalfOfContentOwner'] = on_behalf_of_content_owner unless on_behalf_of_content_owner.nil?
          command.query['onBehalfOfContentOwnerChannel'] = on_behalf_of_content_owner_channel unless on_behalf_of_content_owner_channel.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Creates a video stream. The stream enables you to send your video to YouTube,
        # which can then broadcast the video to your audience. Specify the following
        # properties in the `LiveStream` request body: * **Required:** `snippet.title`, `
        # cdn.frameRate`, `cdn.ingestionType`, and `cdn.resolution`. * **Optional
        # writable properties:** `snippet.description` and `contentDetails.isReusable` (
        # defaults to `true`). Every populated part in the request body must be included
        # in the `part` query parameter. For method-specific error responses, see [
        # liveStreams.insert errors](https://developers.google.com/youtube/data/
        # reference/rest/v3/errors#liveStreams_youtube.liveStreams.insert). For code
        # examples, see [liveStreams.insert code snippets](https://developers.google.com/
        # youtube/data/code_samples/code_snippets?method=liveStreams.insert).
        # @param [Array<String>, String] part
        #   Required. Serves two purposes in this operation: it identifies the properties
        #   that the write operation sets as well as the properties that the API response
        #   includes. Valid `part` values are `cdn`, `contentDetails`, `id`, `snippet`,
        #   and `status`.
        # @param [Google::Apis::YoutubeV3::LiveStream] live_stream_object
        # @param [String] on_behalf_of_content_owner
        #   This parameter is intended exclusively for YouTube content partners. Indicates
        #   that the request's authorization credentials identify a YouTube CMS user who
        #   is acting on behalf of the content owner specified in the parameter value.
        #   This parameter is intended for YouTube content partners that own and manage
        #   many different YouTube channels. It allows content owners to authenticate once
        #   and get access to all their video and channel data, without having to provide
        #   authentication credentials for each individual channel. The CMS account that
        #   the user authenticates with must be linked to the specified YouTube content
        #   owner. To target a channel managed by the content owner, also specify `
        #   onBehalfOfContentOwnerChannel`; without it, the request targets the
        #   authenticated user's own channel.
        # @param [String] on_behalf_of_content_owner_channel
        #   This parameter can only be used in a properly [authorized request](https://
        #   developers.google.com/youtube/data/guides/authentication), and is intended
        #   exclusively for YouTube content partners. Specifies the YouTube channel ID of
        #   the managed channel for the live stream request. Specify this parameter
        #   together with `onBehalfOfContentOwner` to target a channel managed by the
        #   content owner. This parameter can only be used with `onBehalfOfContentOwner`,
        #   the authenticating CMS account must be linked to that content owner, and the
        #   specified channel must be linked to that content owner. This parameter allows
        #   content owners to authenticate once and perform actions on behalf of the
        #   specified channel without providing authentication credentials for each
        #   separate channel.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::YoutubeV3::LiveStream] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::YoutubeV3::LiveStream]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def insert_live_stream(part, live_stream_object = nil, on_behalf_of_content_owner: nil, on_behalf_of_content_owner_channel: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:post, 'youtube/v3/liveStreams', options)
          command.request_representation = Google::Apis::YoutubeV3::LiveStream::Representation
          command.request_object = live_stream_object
          command.response_representation = Google::Apis::YoutubeV3::LiveStream::Representation
          command.response_class = Google::Apis::YoutubeV3::LiveStream
          command.query['onBehalfOfContentOwner'] = on_behalf_of_content_owner unless on_behalf_of_content_owner.nil?
          command.query['onBehalfOfContentOwnerChannel'] = on_behalf_of_content_owner_channel unless on_behalf_of_content_owner_channel.nil?
          command.query['part'] = part unless part.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Returns a list of video streams that match the API request parameters. For
        # method-specific error responses, see [liveStreams.list errors](https://
        # developers.google.com/youtube/data/reference/rest/v3/errors#
        # liveStreams_youtube.liveStreams.list). For code examples, see [liveStreams.
        # list code snippets](https://developers.google.com/youtube/data/code_samples/
        # code_snippets?method=liveStreams.list).
        # @param [Array<String>, String] part
        #   Required. Specifies a comma-separated list of one or more `liveStream`
        #   resource properties that the API response includes. Valid `part` names are `
        #   cdn`, `contentDetails`, `id`, `snippet`, and `status`.
        # @param [Array<String>, String] id
        #   Specifies a comma-separated list of YouTube stream IDs that identify the
        #   streams to retrieve (up to 50 IDs by default). Specify exactly one filter
        #   parameter (`id` or `mine`). Invalid or unauthorized stream IDs are ignored.
        # @param [Fixnum] max_results
        #   Specifies the maximum number of items returned in the result set. Acceptable
        #   values are `0` to `50`, inclusive. The default value is `5`. Pagination
        #   applies only when using `mine=true`; when filtering by `id`, `maxResults`
        #   doesn't cap or paginate the returned streams (except that `maxResults=0`
        #   returns an empty list).
        # @param [Boolean] mine
        #   Set this parameter's value to `true` to retrieve reusable streams owned by the
        #   authenticated user. Specify exactly one filter parameter (`id` or `mine`).
        #   Setting this parameter to `false` returns an error. Non-reusable streams (`
        #   contentDetails.isReusable` set to `false`) aren't returned when using `mine=
        #   true`; retrieve them using the `id` parameter instead.
        # @param [String] on_behalf_of_content_owner
        #   This parameter is intended exclusively for YouTube content partners. Indicates
        #   that the request's authorization credentials identify a YouTube CMS user who
        #   is acting on behalf of the content owner specified in the parameter value.
        #   This parameter is intended for YouTube content partners that own and manage
        #   many different YouTube channels. It allows content owners to authenticate once
        #   and get access to all their video and channel data, without having to provide
        #   authentication credentials for each individual channel. The CMS account that
        #   the user authenticates with must be linked to the specified YouTube content
        #   owner. To target a channel managed by the content owner, also specify `
        #   onBehalfOfContentOwnerChannel` (required when using `mine=true`).
        # @param [String] on_behalf_of_content_owner_channel
        #   This parameter can only be used in a properly [authorized request](https://
        #   developers.google.com/youtube/data/guides/authentication), and is intended
        #   exclusively for YouTube content partners. Specifies the YouTube channel ID of
        #   the managed channel for the live stream request. Specify this parameter
        #   together with `onBehalfOfContentOwner` to target a channel managed by the
        #   content owner. This parameter can only be used with `onBehalfOfContentOwner`,
        #   the authenticating CMS account must be linked to that content owner, and the
        #   specified channel must be linked to that content owner. This parameter allows
        #   content owners to authenticate once and perform actions on behalf of the
        #   specified channel without providing authentication credentials for each
        #   separate channel.
        # @param [String] page_token
        #   Identifies a specific page in the result set that should be returned. In an
        #   API response, the `nextPageToken` and `prevPageToken` properties identify
        #   other pages that can be retrieved.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::YoutubeV3::ListLiveStreamsResponse] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::YoutubeV3::ListLiveStreamsResponse]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def list_live_streams(part, id: nil, max_results: nil, mine: nil, on_behalf_of_content_owner: nil, on_behalf_of_content_owner_channel: nil, page_token: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'youtube/v3/liveStreams', options)
          command.response_representation = Google::Apis::YoutubeV3::ListLiveStreamsResponse::Representation
          command.response_class = Google::Apis::YoutubeV3::ListLiveStreamsResponse
          command.query['id'] = id unless id.nil?
          command.query['maxResults'] = max_results unless max_results.nil?
          command.query['mine'] = mine unless mine.nil?
          command.query['onBehalfOfContentOwner'] = on_behalf_of_content_owner unless on_behalf_of_content_owner.nil?
          command.query['onBehalfOfContentOwnerChannel'] = on_behalf_of_content_owner_channel unless on_behalf_of_content_owner_channel.nil?
          command.query['pageToken'] = page_token unless page_token.nil?
          command.query['part'] = part unless part.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Updates a video stream. If the properties that you want to change can't be
        # updated, create a new stream with the desired settings. Specify the following
        # properties in the `LiveStream` request body: * **Required:** `id` and `snippet.
        # title` (`snippet` must be included in the `part` query parameter). * **
        # Writable properties:** `snippet.title` and `snippet.description`. Omitting `
        # snippet.description` clears its existing value. Both `cdn` and `contentDetails`
        # are optional in the request body. If you include either object (with its
        # corresponding part in `part`), its properties must match the existing stream
        # because `cdn.frameRate`, `cdn.ingestionType`, `cdn.resolution`, and `
        # contentDetails.isReusable` can't be changed after creation. If you include `
        # contentDetails` for a non-reusable stream, explicitly set `contentDetails.
        # isReusable` to `false` because it defaults to `true`. For method-specific
        # error responses, see [liveStreams.update errors](https://developers.google.com/
        # youtube/data/reference/rest/v3/errors#liveStreams_youtube.liveStreams.update).
        # For code examples, see [liveStreams.update code snippets](https://developers.
        # google.com/youtube/data/code_samples/code_snippets?method=liveStreams.update).
        # @param [Array<String>, String] part
        #   Required. Serves two purposes in this operation: it identifies the properties
        #   that the write operation sets as well as the properties that the API response
        #   includes. Valid `part` values are `cdn`, `contentDetails`, `id`, `snippet`,
        #   and `status`. This method overrides the existing values for all mutable
        #   properties contained in any parts that the parameter value specifies. If the
        #   request body omits a value for a mutable property, the existing value for that
        #   property is removed.
        # @param [Google::Apis::YoutubeV3::LiveStream] live_stream_object
        # @param [String] on_behalf_of_content_owner
        #   This parameter is intended exclusively for YouTube content partners. Indicates
        #   that the request's authorization credentials identify a YouTube CMS user who
        #   is acting on behalf of the content owner specified in the parameter value.
        #   This parameter is intended for YouTube content partners that own and manage
        #   many different YouTube channels. It allows content owners to authenticate once
        #   and get access to all their video and channel data, without having to provide
        #   authentication credentials for each individual channel. The CMS account that
        #   the user authenticates with must be linked to the specified YouTube content
        #   owner. To target a channel managed by the content owner, also specify `
        #   onBehalfOfContentOwnerChannel`; without it, the request targets the
        #   authenticated user's own channel.
        # @param [String] on_behalf_of_content_owner_channel
        #   This parameter can only be used in a properly [authorized request](https://
        #   developers.google.com/youtube/data/guides/authentication), and is intended
        #   exclusively for YouTube content partners. Specifies the YouTube channel ID of
        #   the managed channel for the live stream request. Specify this parameter
        #   together with `onBehalfOfContentOwner` to target a channel managed by the
        #   content owner. This parameter can only be used with `onBehalfOfContentOwner`,
        #   the authenticating CMS account must be linked to that content owner, and the
        #   specified channel must be linked to that content owner. This parameter allows
        #   content owners to authenticate once and perform actions on behalf of the
        #   specified channel without providing authentication credentials for each
        #   separate channel.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::YoutubeV3::LiveStream] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::YoutubeV3::LiveStream]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def update_live_stream(part, live_stream_object = nil, on_behalf_of_content_owner: nil, on_behalf_of_content_owner_channel: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:put, 'youtube/v3/liveStreams', options)
          command.request_representation = Google::Apis::YoutubeV3::LiveStream::Representation
          command.request_object = live_stream_object
          command.response_representation = Google::Apis::YoutubeV3::LiveStream::Representation
          command.response_class = Google::Apis::YoutubeV3::LiveStream
          command.query['onBehalfOfContentOwner'] = on_behalf_of_content_owner unless on_behalf_of_content_owner.nil?
          command.query['onBehalfOfContentOwnerChannel'] = on_behalf_of_content_owner_channel unless on_behalf_of_content_owner_channel.nil?
          command.query['part'] = part unless part.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Retrieves a list of members that match the request criteria for a channel. The
        # request must be authorized for a channel-memberships-enabled YouTube channel
        # by the channel owner or by a user who selected that channel during OAuth
        # consent and can view its revenue reports or manage its settings. Access is
        # restricted to allowlisted projects; reach out to your YouTube Partner Manager
        # to request access. For method-specific error responses, see [members.list
        # errors](https://developers.google.com/youtube/data/reference/rest/v3/errors#
        # members_youtube.members.list).
        # @param [Array<String>, String] part
        #   Required. Specifies the `member` resource parts that the API response includes.
        #   Set the parameter value to `snippet`.
        # @param [String] filter_by_member_channel_id
        #   Specifies a comma-separated list of YouTube channel IDs (for example, `UC_1,
        #   UC_2,UC_3`) to check the membership status of specific users. Only members in
        #   this list are included in the response, and unrecognized channel IDs are
        #   ignored. Up to 100 channel IDs can be specified per call.
        # @param [String] has_access_to_level
        #   Specifies a membership level ID that sets the minimum level members in the
        #   result set must have access to. Corresponds to the [`id`](https://developers.
        #   google.com/youtube/data/reference/rest/v3/membershipsLevels#MembershipsLevel.
        #   FIELDS.id) property of a `membershipsLevel` resource.
        # @param [Fixnum] max_results
        #   Specifies the maximum number of items returned in the result set. Acceptable
        #   values are `0` to `1000`, inclusive. The default value is `5`.
        # @param [String] mode
        #   Specifies which channel members to return. The default value is `all_current`.
        #   * `all_current` (default): Returns current members from newest to oldest. The
        #   end of the list is reached when the response doesn't contain a `nextPageToken`.
        #   * `updates`: Returns only members that joined, rejoined, or upgraded since
        #   the previous API call, ordered from oldest update to newest. The first call
        #   without a `pageToken` starts a new update stream and returns no members; poll
        #   with the returned `nextPageToken` before it expires to retrieve subsequent
        #   updates. Every `updates` response includes a `nextPageToken`.
        # @param [String] page_token
        #   Identifies a specific page in the result set to return. Use the `nextPageToken`
        #   value from a previous API response. Each token is specific to the `mode` used
        #   in the original request; passing a token with a different `mode` returns HTTP
        #   400 `invalidMode`. Tokens expire after a limited time and return HTTP 400 `
        #   invalidPageToken` if reused after expiration.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::YoutubeV3::MemberListResponse] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::YoutubeV3::MemberListResponse]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def list_members(part, filter_by_member_channel_id: nil, has_access_to_level: nil, max_results: nil, mode: nil, page_token: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'youtube/v3/members', options)
          command.response_representation = Google::Apis::YoutubeV3::MemberListResponse::Representation
          command.response_class = Google::Apis::YoutubeV3::MemberListResponse
          command.query['filterByMemberChannelId'] = filter_by_member_channel_id unless filter_by_member_channel_id.nil?
          command.query['hasAccessToLevel'] = has_access_to_level unless has_access_to_level.nil?
          command.query['maxResults'] = max_results unless max_results.nil?
          command.query['mode'] = mode unless mode.nil?
          command.query['pageToken'] = page_token unless page_token.nil?
          command.query['part'] = part unless part.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Returns the approved pricing levels offered by the channel that authorized the
        # API request. This method applies only to the authorized, channel-memberships-
        # enabled YouTube channel (or a channel delegated during OAuth consent where the
        # caller holds monetization read permission). Approved levels are returned in
        # implicit display order (from lowest to highest price) with the following
        # outcomes: * If channel memberships are enabled or paused and the channel has
        # approved pricing levels, the API returns the list of levels. * If channel
        # memberships are enabled or paused with no approved pricing levels, the API
        # returns an empty list. * If channel memberships aren't enabled (or the
        # authenticated account has no channel), the API returns a `400
        # channelMembershipsNotEnabled` error. For method-specific error responses, see [
        # membershipsLevels.list errors](https://developers.google.com/youtube/data/
        # reference/rest/v3/errors#membershipsLevels_youtube.membershipsLevels.list).
        # @param [Array<String>, String] part
        #   Required. Specifies a comma-separated list of one or more `membershipsLevel`
        #   resource parts that the API response includes. Valid values are `id` and `
        #   snippet`. The `id` property is always included in each returned resource, even
        #   if you only request `snippet`.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::YoutubeV3::MembershipsLevelListResponse] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::YoutubeV3::MembershipsLevelListResponse]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def list_memberships_levels(part, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'youtube/v3/membershipsLevels', options)
          command.response_representation = Google::Apis::YoutubeV3::MembershipsLevelListResponse::Representation
          command.response_class = Google::Apis::YoutubeV3::MembershipsLevelListResponse
          command.query['part'] = part unless part.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Deletes a playlist thumbnail image. Deleting images from podcast playlists isn'
        # t supported (`403 forbidden`); undesignate the playlist as a podcast before
        # deleting its image. For method-specific error responses, see [playlistImages.
        # delete errors](https://developers.google.com/youtube/data/reference/rest/v3/
        # errors#playlistImages_youtube.playlistImages.delete).
        # @param [String] id
        #   Required. Identifies the playlist image to delete, using the `id` property
        #   returned by `playlistImages.list` or `playlistImages.insert`.
        # @param [String] on_behalf_of_content_owner
        #   Intended exclusively for YouTube content partners and valid only in an [
        #   authorized request](https://developers.google.com/youtube/data/guides/
        #   authentication). Indicates that the request's authorization credentials
        #   identify a YouTube CMS user acting on behalf of the specified content owner,
        #   allowing partners that manage multiple channels to authenticate once and
        #   access data for linked channels.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [NilClass] No result returned for this method
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [void]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def delete_playlist_image(id: nil, on_behalf_of_content_owner: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:delete, 'youtube/v3/playlistImages', options)
          command.query['id'] = id unless id.nil?
          command.query['onBehalfOfContentOwner'] = on_behalf_of_content_owner unless on_behalf_of_content_owner.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Uploads a custom thumbnail image and adds it to a playlist. This method
        # requires a media upload to the upload URI (`/upload/youtube/v3/playlistImages`)
        # ; metadata-only requests fail. Uploaded images must conform to these
        # constraints: * **Maximum file size:** 50 MiB * **Accepted aspect ratio:** 1:1 (
        # square), within 5% tolerance * **Accepted media MIME types:** `image/jpeg`, `
        # image/png`, `application/octet-stream` (decoded image must be JPEG or PNG) In
        # the `PlaylistImage` request body, specify `snippet.playlistId` and `snippet.
        # type` (must be `hero`). Do not specify `id`, `snippet.width`, or `snippet.
        # height`, which fail with `400 invalidFieldSpecified`. If an image of that type
        # already exists on the playlist, the request fails with `409
        # imageTypeAlreadyExists`; call `playlistImages.update` instead. The playlist's
        # channel must be eligible for custom thumbnails, or the request fails with `403
        # forbidden`. For method-specific error responses, see [playlistImages.insert
        # errors](https://developers.google.com/youtube/data/reference/rest/v3/errors#
        # playlistImages_youtube.playlistImages.insert).
        # @param [Google::Apis::YoutubeV3::PlaylistImage] playlist_image_object
        # @param [String] on_behalf_of_content_owner
        #   Intended exclusively for YouTube content partners and valid only in an [
        #   authorized request](https://developers.google.com/youtube/data/guides/
        #   authentication). Indicates that the request's authorization credentials
        #   identify a YouTube CMS user acting on behalf of the specified content owner,
        #   allowing partners that manage multiple channels to authenticate once and
        #   access data for linked channels.
        # @param [String] on_behalf_of_content_owner_channel
        #   Intended exclusively for YouTube content partners and valid only in an [
        #   authorized request](https://developers.google.com/youtube/data/guides/
        #   authentication). Specifies the YouTube channel ID of a channel managed by the
        #   content owner in `onBehalfOfContentOwner`. This parameter is optional when `
        #   onBehalfOfContentOwner` is set, and can only be used together with `
        #   onBehalfOfContentOwner`. The authenticating CMS account and the specified
        #   channel must both be linked to that content owner.
        # @param [Array<String>, String] part
        #   Required. Specifies a comma-separated list of one or more `playlistImage`
        #   resource properties that the API response includes. The only supported value
        #   is `snippet`, which returns `snippet` and its child properties.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [IO, String] upload_source
        #   IO stream or filename containing content to upload
        # @param [String] content_type
        #   Content type of the uploaded content.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::YoutubeV3::PlaylistImage] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::YoutubeV3::PlaylistImage]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def insert_playlist_image(playlist_image_object = nil, on_behalf_of_content_owner: nil, on_behalf_of_content_owner_channel: nil, part: nil, fields: nil, quota_user: nil, upload_source: nil, content_type: nil, options: nil, &block)
          if upload_source.nil?
            command = make_simple_command(:post, 'youtube/v3/playlistImages', options)
          else
            command = make_upload_command(:post, 'youtube/v3/playlistImages', options)
            command.upload_source = upload_source
            command.upload_content_type = content_type
          end
          command.request_representation = Google::Apis::YoutubeV3::PlaylistImage::Representation
          command.request_object = playlist_image_object
          command.response_representation = Google::Apis::YoutubeV3::PlaylistImage::Representation
          command.response_class = Google::Apis::YoutubeV3::PlaylistImage
          command.query['onBehalfOfContentOwner'] = on_behalf_of_content_owner unless on_behalf_of_content_owner.nil?
          command.query['onBehalfOfContentOwnerChannel'] = on_behalf_of_content_owner_channel unless on_behalf_of_content_owner_channel.nil?
          command.query['part'] = part unless part.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Returns a collection of playlist images that match the API request parameters.
        # Only standard playlists (`PL` prefix) are supported; other playlist types fail
        # with `400 playlistTypeUnsupported`. Unauthenticated requests (using an API key)
        # can list images for public playlists. Retrieving images for private playlists
        # requires OAuth 2.0 authorization; unauthorized requests for private playlists
        # return `404 notFound`. For method-specific error responses, see [
        # playlistImages.list errors](https://developers.google.com/youtube/data/
        # reference/rest/v3/errors#playlistImages_youtube.playlistImages.list).
        # @param [Fixnum] max_results
        #   Specifies the maximum number of items returned in the result set. Acceptable
        #   values are `0` to `50`, inclusive. The default value is `5`.
        # @param [String] on_behalf_of_content_owner
        #   Intended exclusively for YouTube content partners and valid only in an [
        #   authorized request](https://developers.google.com/youtube/data/guides/
        #   authentication). Indicates that the request's authorization credentials
        #   identify a YouTube CMS user acting on behalf of the specified content owner,
        #   allowing partners that manage multiple channels to authenticate once and
        #   access data for linked channels.
        # @param [String] on_behalf_of_content_owner_channel
        #   Intended exclusively for YouTube content partners and valid only in an [
        #   authorized request](https://developers.google.com/youtube/data/guides/
        #   authentication). Specifies the YouTube channel ID of a channel managed by the
        #   content owner in `onBehalfOfContentOwner`. This parameter is optional when `
        #   onBehalfOfContentOwner` is set, and can only be used together with `
        #   onBehalfOfContentOwner`. The authenticating CMS account and the specified
        #   channel must both be linked to that content owner.
        # @param [String] page_token
        #   The `pageToken` parameter identifies a specific page in the result set that
        #   should be returned. In an API response, the `nextPageToken` and `prevPageToken`
        #   properties identify other pages that could be retrieved.
        # @param [String] parent
        #   Required. Specifies the unique ID of the playlist whose images to retrieve.
        #   Only standard playlists (`PL` prefix) are supported.
        # @param [Array<String>, String] part
        #   Required. Specifies a comma-separated list of one or more `playlistImage`
        #   resource properties that the API response includes. The only supported value
        #   is `snippet`, which returns `snippet` and its child properties.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::YoutubeV3::PlaylistImageListResponse] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::YoutubeV3::PlaylistImageListResponse]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def list_playlist_images(max_results: nil, on_behalf_of_content_owner: nil, on_behalf_of_content_owner_channel: nil, page_token: nil, parent: nil, part: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'youtube/v3/playlistImages', options)
          command.response_representation = Google::Apis::YoutubeV3::PlaylistImageListResponse::Representation
          command.response_class = Google::Apis::YoutubeV3::PlaylistImageListResponse
          command.query['maxResults'] = max_results unless max_results.nil?
          command.query['onBehalfOfContentOwner'] = on_behalf_of_content_owner unless on_behalf_of_content_owner.nil?
          command.query['onBehalfOfContentOwnerChannel'] = on_behalf_of_content_owner_channel unless on_behalf_of_content_owner_channel.nil?
          command.query['pageToken'] = page_token unless page_token.nil?
          command.query['parent'] = parent unless parent.nil?
          command.query['part'] = part unless part.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Updates the thumbnail image for an existing playlist. This method requires a
        # media upload to the upload URI (`/upload/youtube/v3/playlistImages`); metadata-
        # only requests fail. Uploaded images must conform to these constraints: * **
        # Maximum file size:** 50 MiB * **Accepted aspect ratio:** 1:1 (square), within
        # 5% tolerance * **Accepted media MIME types:** `image/jpeg`, `image/png`, `
        # application/octet-stream` (decoded image must be JPEG or PNG) In the `
        # PlaylistImage` request body, specify `id` (the playlist image ID returned by `
        # playlistImages.list` or `playlistImages.insert`). Do not specify `snippet` (
        # fails with `400 snippetNotAllowed`) and do not pass a `part` query parameter (
        # fails with `400 unexpectedPart`). The image must already exist on the playlist,
        # or the request fails with `404 playlistImageNotFound`; call `playlistImages.
        # insert` to add a new image. The playlist's channel must be eligible for custom
        # thumbnails, or the request fails with `403 forbidden`. For method-specific
        # error responses, see [playlistImages.update errors](https://developers.google.
        # com/youtube/data/reference/rest/v3/errors#playlistImages_youtube.
        # playlistImages.update).
        # @param [Google::Apis::YoutubeV3::PlaylistImage] playlist_image_object
        # @param [String] on_behalf_of_content_owner
        #   Intended exclusively for YouTube content partners and valid only in an [
        #   authorized request](https://developers.google.com/youtube/data/guides/
        #   authentication). Indicates that the request's authorization credentials
        #   identify a YouTube CMS user acting on behalf of the specified content owner,
        #   allowing partners that manage multiple channels to authenticate once and
        #   access data for linked channels.
        # @param [Array<String>, String] part
        #   Unsupported on `playlistImages.update`. Passing `part` fails with `400
        #   unexpectedPart`.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [IO, String] upload_source
        #   IO stream or filename containing content to upload
        # @param [String] content_type
        #   Content type of the uploaded content.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::YoutubeV3::PlaylistImage] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::YoutubeV3::PlaylistImage]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def update_playlist_image(playlist_image_object = nil, on_behalf_of_content_owner: nil, part: nil, fields: nil, quota_user: nil, upload_source: nil, content_type: nil, options: nil, &block)
          if upload_source.nil?
            command = make_simple_command(:put, 'youtube/v3/playlistImages', options)
          else
            command = make_upload_command(:put, 'youtube/v3/playlistImages', options)
            command.upload_source = upload_source
            command.upload_content_type = content_type
          end
          command.request_representation = Google::Apis::YoutubeV3::PlaylistImage::Representation
          command.request_object = playlist_image_object
          command.response_representation = Google::Apis::YoutubeV3::PlaylistImage::Representation
          command.response_class = Google::Apis::YoutubeV3::PlaylistImage
          command.query['onBehalfOfContentOwner'] = on_behalf_of_content_owner unless on_behalf_of_content_owner.nil?
          command.query['part'] = part unless part.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Deletes a playlist item. If successful, this method returns an HTTP `204 No
        # Content` response with an empty body. For method-specific error responses, see
        # [playlistItems.delete errors](https://developers.google.com/youtube/data/
        # reference/rest/v3/errors#playlistItems_youtube.playlistItems.delete). For code
        # examples, see [playlistItems.delete code snippets](https://developers.google.
        # com/youtube/data/code_samples/code_snippets?method=playlistItems.delete).
        # @param [String] id
        #   Required. Identifies the playlist item to delete, using the `id` property from
        #   a `playlistItem` resource.
        # @param [String] on_behalf_of_content_owner
        #   Intended exclusively for YouTube content partners and valid only in an [
        #   authorized request](https://developers.google.com/youtube/data/guides/
        #   authentication). Indicates that the request's authorization credentials
        #   identify a YouTube CMS user acting on behalf of the specified content owner,
        #   allowing partners that manage multiple channels to authenticate once and
        #   access data for linked channels. The authenticating CMS account must be [
        #   linked to the specified content owner](https://support.google.com/youtube/
        #   answer/4524878).
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [NilClass] No result returned for this method
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [void]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def delete_playlist_item(id, on_behalf_of_content_owner: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:delete, 'youtube/v3/playlistItems', options)
          command.query['id'] = id unless id.nil?
          command.query['onBehalfOfContentOwner'] = on_behalf_of_content_owner unless on_behalf_of_content_owner.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Adds a resource to a playlist. In the `PlaylistItem` request body, specify
        # values for `snippet.playlistId` and `snippet.resourceId` (with `kind` set to `
        # youtube#video` and `videoId` set to the video ID). You can optionally set `
        # snippet.position` if the playlist uses manual sorting. All other request body
        # fields (including `contentDetails.note`, `contentDetails.startAt`, and `
        # contentDetails.endAt`) are ignored; call `playlistItems.update` after
        # inserting to set `contentDetails.note`. For method-specific error responses,
        # see [playlistItems.insert errors](https://developers.google.com/youtube/data/
        # reference/rest/v3/errors#playlistItems_youtube.playlistItems.insert). For code
        # examples, see [playlistItems.insert code snippets](https://developers.google.
        # com/youtube/data/code_samples/code_snippets?method=playlistItems.insert).
        # @param [Array<String>, String] part
        #   Required. Identifies both the properties that the write operation sets and the
        #   properties that the API response includes. Valid values are `contentDetails`, `
        #   id`, `snippet`, and `status`. The value must include `snippet`, and any part
        #   populated in the request body (other than `id`) must also be listed in `part`.
        # @param [Google::Apis::YoutubeV3::PlaylistItem] playlist_item_object
        # @param [String] on_behalf_of_content_owner
        #   Intended exclusively for YouTube content partners and valid only in an [
        #   authorized request](https://developers.google.com/youtube/data/guides/
        #   authentication). Indicates that the request's authorization credentials
        #   identify a YouTube CMS user acting on behalf of the specified content owner,
        #   allowing partners that manage multiple channels to authenticate once and
        #   access data for linked channels. The authenticating CMS account must be [
        #   linked to the specified content owner](https://support.google.com/youtube/
        #   answer/4524878).
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::YoutubeV3::PlaylistItem] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::YoutubeV3::PlaylistItem]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def insert_playlist_item(part, playlist_item_object = nil, on_behalf_of_content_owner: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:post, 'youtube/v3/playlistItems', options)
          command.request_representation = Google::Apis::YoutubeV3::PlaylistItem::Representation
          command.request_object = playlist_item_object
          command.response_representation = Google::Apis::YoutubeV3::PlaylistItem::Representation
          command.response_class = Google::Apis::YoutubeV3::PlaylistItem
          command.query['onBehalfOfContentOwner'] = on_behalf_of_content_owner unless on_behalf_of_content_owner.nil?
          command.query['part'] = part unless part.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Returns a collection of playlist items that match the API request parameters.
        # You can retrieve all of the playlist items in a specified playlist or retrieve
        # one or more playlist items by their unique IDs. Retrieving items in a public
        # or unlisted playlist doesn't require OAuth 2.0 authorization. Retrieving items
        # in a private playlist or using `onBehalfOfContentOwner` requires authorization.
        # For method-specific error responses, see [playlistItems.list errors](https://
        # developers.google.com/youtube/data/reference/rest/v3/errors#
        # playlistItems_youtube.playlistItems.list). For code examples, see [
        # playlistItems.list code snippets](https://developers.google.com/youtube/data/
        # code_samples/code_snippets?method=playlistItems.list).
        # @param [Array<String>, String] part
        #   Required. Specifies a comma-separated list of one or more `playlistItem`
        #   resource properties that the API response includes. If the parameter
        #   identifies a property that contains child properties, the child properties are
        #   included in the response. For example, in a `playlistItem` resource, the `
        #   snippet` property contains fields such as `title`, `description`, `position`,
        #   and `resourceId`. Setting `part=snippet` returns all of those properties.
        #   Valid values are `contentDetails`, `id`, `snippet`, and `status`.
        # @param [Array<String>, String] id
        #   Specifies a comma-separated list of one or more unique playlist item IDs (up
        #   to 50 IDs). Specify exactly one filter parameter (`id` or `playlistId`). When `
        #   id` is specified, `maxResults`, `pageToken`, and `videoId` are ignored and all
        #   matching items are returned in a single page.
        # @param [Fixnum] max_results
        #   Specifies the maximum number of items returned in the result set. Acceptable
        #   values are `0` to `50`, inclusive. The default value is `5`. Applies only when
        #   `playlistId` is specified; ignored when `id` is specified.
        # @param [String] on_behalf_of_content_owner
        #   Intended exclusively for YouTube content partners and valid only in an [
        #   authorized request](https://developers.google.com/youtube/data/guides/
        #   authentication). Indicates that the request's authorization credentials
        #   identify a YouTube CMS user acting on behalf of the specified content owner,
        #   allowing partners that manage multiple channels to authenticate once and
        #   access data for linked channels. The authenticating CMS account must be [
        #   linked to the specified content owner](https://support.google.com/youtube/
        #   answer/4524878).
        # @param [String] page_token
        #   Identifies a specific page in the result set to return. In an API response,
        #   the `nextPageToken` and `prevPageToken` properties identify other pages that
        #   can be retrieved. Applies only when `playlistId` is specified; ignored when `
        #   id` is specified.
        # @param [String] playlist_id
        #   Specifies the unique ID of the playlist for which you want to retrieve
        #   playlist items. Specify exactly one filter parameter (`id` or `playlistId`).
        #   Unsupported playlist types (such as watch history or watch later) return an
        #   empty list.
        # @param [String] video_id
        #   Specifies that the request returns only playlist items that contain the
        #   specified video. Applies only when `playlistId` is specified; ignored when `id`
        #   is specified.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::YoutubeV3::ListPlaylistItemsResponse] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::YoutubeV3::ListPlaylistItemsResponse]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def list_playlist_items(part, id: nil, max_results: nil, on_behalf_of_content_owner: nil, page_token: nil, playlist_id: nil, video_id: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'youtube/v3/playlistItems', options)
          command.response_representation = Google::Apis::YoutubeV3::ListPlaylistItemsResponse::Representation
          command.response_class = Google::Apis::YoutubeV3::ListPlaylistItemsResponse
          command.query['id'] = id unless id.nil?
          command.query['maxResults'] = max_results unless max_results.nil?
          command.query['onBehalfOfContentOwner'] = on_behalf_of_content_owner unless on_behalf_of_content_owner.nil?
          command.query['pageToken'] = page_token unless page_token.nil?
          command.query['part'] = part unless part.nil?
          command.query['playlistId'] = playlist_id unless playlist_id.nil?
          command.query['videoId'] = video_id unless video_id.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Modifies a playlist item. For example, you can update the item's position in
        # the playlist or its `contentDetails.note`. In the `PlaylistItem` request body,
        # specify values for `id`, `snippet.playlistId`, and `snippet.resourceId` (with `
        # kind` set to `youtube#video` and `videoId` set to the video ID). You can set `
        # snippet.position` (for manually sorted playlists) and `contentDetails.note` (
        # up to 280 characters, when `contentDetails` is included in `part`). If the
        # playlist uses manual sorting and the request omits `snippet.position`, the
        # item moves to position `0`. If `part` includes `contentDetails` and the
        # request omits `contentDetails.note`, any existing note is cleared. All other
        # request body fields (including deprecated `contentDetails.startAt` and `
        # contentDetails.endAt`) are ignored. For method-specific error responses, see [
        # playlistItems.update errors](https://developers.google.com/youtube/data/
        # reference/rest/v3/errors#playlistItems_youtube.playlistItems.update). For code
        # examples, see [playlistItems.update code snippets](https://developers.google.
        # com/youtube/data/code_samples/code_snippets?method=playlistItems.update).
        # @param [Array<String>, String] part
        #   Required. Identifies both the properties that the write operation sets and the
        #   properties that the API response includes. Valid values are `contentDetails`, `
        #   id`, `snippet`, and `status`. The value must include `snippet`, and any part
        #   populated in the request body (other than `id`) must also be listed in `part`.
        #   Updating a part overwrites mutable properties in that part. For example, if `
        #   part` includes `contentDetails`, `contentDetails.note` is updated to the value
        #   in the request body or cleared if omitted. On a manually sorted playlist,
        #   omitting `snippet.position` moves the item to position `0`.
        # @param [Google::Apis::YoutubeV3::PlaylistItem] playlist_item_object
        # @param [String] on_behalf_of_content_owner
        #   Intended exclusively for YouTube content partners and valid only in an [
        #   authorized request](https://developers.google.com/youtube/data/guides/
        #   authentication). Indicates that the request's authorization credentials
        #   identify a YouTube CMS user acting on behalf of the specified content owner,
        #   allowing partners that manage multiple channels to authenticate once and
        #   access data for linked channels. The authenticating CMS account must be [
        #   linked to the specified content owner](https://support.google.com/youtube/
        #   answer/4524878).
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::YoutubeV3::PlaylistItem] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::YoutubeV3::PlaylistItem]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def update_playlist_item(part, playlist_item_object = nil, on_behalf_of_content_owner: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:put, 'youtube/v3/playlistItems', options)
          command.request_representation = Google::Apis::YoutubeV3::PlaylistItem::Representation
          command.request_object = playlist_item_object
          command.response_representation = Google::Apis::YoutubeV3::PlaylistItem::Representation
          command.response_class = Google::Apis::YoutubeV3::PlaylistItem
          command.query['onBehalfOfContentOwner'] = on_behalf_of_content_owner unless on_behalf_of_content_owner.nil?
          command.query['part'] = part unless part.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Deletes a playlist. If successful, this method returns an HTTP `204 No Content`
        # response with an empty body. Only standard user playlists (`PL` prefix) can
        # be deleted; other playlist types fail with `400 playlistOperationUnsupported`.
        # For method-specific error responses, see [playlists.delete errors](https://
        # developers.google.com/youtube/data/reference/rest/v3/errors#playlists_youtube.
        # playlists.delete). For code examples, see [playlists.delete code snippets](
        # https://developers.google.com/youtube/data/code_samples/code_snippets?method=
        # playlists.delete).
        # @param [String] id
        #   Required. Specifies the YouTube playlist ID of the playlist to delete, using
        #   the `id` property from a `playlist` resource.
        # @param [String] on_behalf_of_content_owner
        #   Intended exclusively for YouTube content partners and valid only in an [
        #   authorized request](https://developers.google.com/youtube/data/guides/
        #   authentication). Indicates that the request's authorization credentials
        #   identify a YouTube CMS user acting on behalf of the specified content owner,
        #   allowing partners that manage multiple channels to authenticate once and
        #   manage playlists for linked channels.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [NilClass] No result returned for this method
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [void]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def delete_playlist(id, on_behalf_of_content_owner: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:delete, 'youtube/v3/playlists', options)
          command.query['id'] = id unless id.nil?
          command.query['onBehalfOfContentOwner'] = on_behalf_of_content_owner unless on_behalf_of_content_owner.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Creates a playlist. In the `Playlist` request body, specify `snippet.title` (
        # required). You can also set `snippet.description`, `snippet.defaultLanguage`, `
        # status.privacyStatus` (defaults to `private` when omitted), and `localizations`
        # (requires `snippet.defaultLanguage` and `localizations` in `part`). Every
        # resource part included in the request body must also be listed in the `part`
        # parameter. You can't set `status.podcastStatus` when creating a playlist; use [
        # `playlists.update`](https://developers.google.com/youtube/data/reference/rest/
        # v3/playlists/update) after uploading a square playlist image. For method-
        # specific error responses, see [playlists.insert errors](https://developers.
        # google.com/youtube/data/reference/rest/v3/errors#playlists_youtube.playlists.
        # insert). For code examples, see [playlists.insert code snippets](https://
        # developers.google.com/youtube/data/code_samples/code_snippets?method=playlists.
        # insert).
        # @param [Array<String>, String] part
        #   Required. Identifies the `playlist` resource properties that the write
        #   operation sets as well as the properties that the API response includes. Valid
        #   values are `contentDetails`, `id`, `localizations`, `player`, `snippet`, and `
        #   status`. You must include `snippet` and any other writable part (`status` or `
        #   localizations`) provided in the request body.
        # @param [Google::Apis::YoutubeV3::Playlist] playlist_object
        # @param [String] on_behalf_of_content_owner
        #   Intended exclusively for YouTube content partners and valid only in an [
        #   authorized request](https://developers.google.com/youtube/data/guides/
        #   authentication). Indicates that the request's authorization credentials
        #   identify a YouTube CMS user acting on behalf of the specified content owner,
        #   allowing partners that manage multiple channels to authenticate once and act
        #   on behalf of linked channels. You must also specify `
        #   onBehalfOfContentOwnerChannel` when using this parameter.
        # @param [String] on_behalf_of_content_owner_channel
        #   Intended exclusively for YouTube content partners and valid only in an [
        #   authorized request](https://developers.google.com/youtube/data/guides/
        #   authentication). Specifies the YouTube channel ID of the channel for which the
        #   playlist is being created. This parameter is required when `
        #   onBehalfOfContentOwner` is specified, and can only be used together with it.
        #   Both the authenticating CMS account and the specified channel must be linked
        #   to the content owner identified by `onBehalfOfContentOwner`.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::YoutubeV3::Playlist] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::YoutubeV3::Playlist]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def insert_playlist(part, playlist_object = nil, on_behalf_of_content_owner: nil, on_behalf_of_content_owner_channel: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:post, 'youtube/v3/playlists', options)
          command.request_representation = Google::Apis::YoutubeV3::Playlist::Representation
          command.request_object = playlist_object
          command.response_representation = Google::Apis::YoutubeV3::Playlist::Representation
          command.response_class = Google::Apis::YoutubeV3::Playlist
          command.query['onBehalfOfContentOwner'] = on_behalf_of_content_owner unless on_behalf_of_content_owner.nil?
          command.query['onBehalfOfContentOwnerChannel'] = on_behalf_of_content_owner_channel unless on_behalf_of_content_owner_channel.nil?
          command.query['part'] = part unless part.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Returns a collection of playlists that match the API request parameters. For
        # example, you can retrieve all playlists that the authenticated user owns, or
        # retrieve one or more playlists by their unique IDs. Unauthenticated requests (
        # using an API key) can retrieve public playlists using `channelId`, or public
        # and unlisted playlists using `id`. Retrieving private playlists, listing
        # unlisted playlists using `channelId`, using `mine=true`, or specifying `
        # onBehalfOfContentOwner` requires OAuth 2.0 authorization. For method-specific
        # error responses, see [playlists.list errors](https://developers.google.com/
        # youtube/data/reference/rest/v3/errors#playlists_youtube.playlists.list). For
        # code examples, see [playlists.list code snippets](https://developers.google.
        # com/youtube/data/code_samples/code_snippets?method=playlists.list).
        # @param [Array<String>, String] part
        #   Required. Specifies a comma-separated list of one or more `playlist` resource
        #   properties that the API response includes. If the parameter identifies a
        #   property that contains child properties, the child properties are included in
        #   the response. For example, in a `playlist` resource, `snippet` contains
        #   properties such as `title`, `description`, `channelId`, and `publishedAt`, so
        #   setting `part=snippet` returns all of those properties. Valid values are `
        #   contentDetails`, `id`, `localizations`, `player`, `snippet`, and `status`.
        # @param [String] channel_id
        #   Specifies a YouTube channel ID to return that channel's playlists. Specify
        #   exactly one filter parameter (`channelId`, `id`, or `mine`). Unauthenticated
        #   requests return public playlists; authenticated requests by the channel owner
        #   or an authorized content owner also return private and unlisted playlists.
        # @param [String] hl
        #   Instructs the API to retrieve localized resource metadata for a specific [
        #   application language that YouTube supports](https://developers.google.com/
        #   youtube/data/reference/rest/v3/i18nLanguages). The value must be a language
        #   code returned by [`i18nLanguages.list`](https://developers.google.com/youtube/
        #   data/reference/rest/v3/i18nLanguages/list). When localized details are
        #   available in that language, `snippet.localized` contains the localized values;
        #   otherwise, `snippet.localized` contains details in the playlist's default
        #   language.
        # @param [Array<String>, String] id
        #   Specifies a comma-separated list of up to 50 YouTube playlist IDs for the
        #   resources to retrieve. Specify exactly one filter parameter (`channelId`, `id`,
        #   or `mine`). Unreadable or unsupported playlist IDs are omitted from the
        #   response.
        # @param [Fixnum] max_results
        #   Specifies the maximum number of items returned in the result set. Acceptable
        #   values are `0` to `50`, inclusive. The default value is `5`. Setting `0`
        #   returns an empty result set. When filtering by `id`, non-zero values are still
        #   validated and populate pagination metadata (`pageInfo.resultsPerPage` and page
        #   tokens), but do not limit the returned `items`.
        # @param [Boolean] mine
        #   Set this parameter's value to `true` to return only playlists owned by the
        #   authenticated user. Requires OAuth 2.0 authorization, and setting `false`
        #   returns an error. Specify exactly one filter parameter (`channelId`, `id`, or `
        #   mine`).
        # @param [String] on_behalf_of_content_owner
        #   Intended exclusively for YouTube content partners and valid only in an [
        #   authorized request](https://developers.google.com/youtube/data/guides/
        #   authentication). Indicates that the request's authorization credentials
        #   identify a YouTube CMS user acting on behalf of the specified content owner,
        #   allowing partners that manage multiple channels to authenticate once and
        #   access data for linked channels. When combining this parameter with `mine=true`
        #   , you must also specify `onBehalfOfContentOwnerChannel`.
        # @param [String] on_behalf_of_content_owner_channel
        #   Intended exclusively for YouTube content partners and valid only in an [
        #   authorized request](https://developers.google.com/youtube/data/guides/
        #   authentication). Specifies the YouTube channel ID of the managed channel whose
        #   playlists are being retrieved. This parameter can only be used together with `
        #   onBehalfOfContentOwner`, and is required when using `onBehalfOfContentOwner`
        #   with `mine=true`. Both the authenticating CMS account and the specified
        #   channel must be linked to the content owner identified by `
        #   onBehalfOfContentOwner`.
        # @param [String] page_token
        #   Identifies a specific page in the result set to return. In an API response, `
        #   nextPageToken` and `prevPageToken` identify other pages that can be retrieved.
        #   When filtering by `id`, `pageToken` is still validated and used to populate
        #   pagination metadata, but does not paginate the returned `items`.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::YoutubeV3::ListPlaylistResponse] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::YoutubeV3::ListPlaylistResponse]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def list_playlists(part, channel_id: nil, hl: nil, id: nil, max_results: nil, mine: nil, on_behalf_of_content_owner: nil, on_behalf_of_content_owner_channel: nil, page_token: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'youtube/v3/playlists', options)
          command.response_representation = Google::Apis::YoutubeV3::ListPlaylistResponse::Representation
          command.response_class = Google::Apis::YoutubeV3::ListPlaylistResponse
          command.query['channelId'] = channel_id unless channel_id.nil?
          command.query['hl'] = hl unless hl.nil?
          command.query['id'] = id unless id.nil?
          command.query['maxResults'] = max_results unless max_results.nil?
          command.query['mine'] = mine unless mine.nil?
          command.query['onBehalfOfContentOwner'] = on_behalf_of_content_owner unless on_behalf_of_content_owner.nil?
          command.query['onBehalfOfContentOwnerChannel'] = on_behalf_of_content_owner_channel unless on_behalf_of_content_owner_channel.nil?
          command.query['pageToken'] = page_token unless page_token.nil?
          command.query['part'] = part unless part.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Modifies a playlist. For example, you can change a playlist's title,
        # description, or privacy status. In the `Playlist` request body, specify `id`
        # and `snippet.title` (required). You can also set `snippet.description`, `
        # snippet.defaultLanguage`, `status.privacyStatus`, `status.podcastStatus` (
        # enabling requires a square playlist image), and `localizations` (requires `
        # snippet.defaultLanguage` and `localizations` in `part`). Every resource part
        # included in the request body must also be listed in the `part` parameter.
        # Omitting `snippet.description`, `snippet.defaultLanguage`, or `localizations`
        # clears their existing values (including when `localizations` is omitted from `
        # part`). Omitting `status.privacyStatus` or `status.podcastStatus` preserves
        # their existing values. Only standard user playlists (`PL` prefix) and legacy
        # favorites playlists (`FL` prefix) can be updated; other playlist types fail
        # with `400 playlistOperationUnsupported`. For method-specific error responses,
        # see [playlists.update errors](https://developers.google.com/youtube/data/
        # reference/rest/v3/errors#playlists_youtube.playlists.update). For code
        # examples, see [playlists.update code snippets](https://developers.google.com/
        # youtube/data/code_samples/code_snippets?method=playlists.update).
        # @param [Array<String>, String] part
        #   Required. Identifies the `playlist` resource properties that the write
        #   operation sets as well as the properties that the API response includes. Valid
        #   values are `contentDetails`, `id`, `localizations`, `player`, `snippet`, and `
        #   status`. You must include `snippet` and any other writable part (`status` or `
        #   localizations`) provided in the request body. Omitted `snippet.description`, `
        #   snippet.defaultLanguage`, and `localizations` values are cleared, while
        #   omitted `status.privacyStatus` and `status.podcastStatus` values are preserved.
        # @param [Google::Apis::YoutubeV3::Playlist] playlist_object
        # @param [String] on_behalf_of_content_owner
        #   Intended exclusively for YouTube content partners and valid only in an [
        #   authorized request](https://developers.google.com/youtube/data/guides/
        #   authentication). Indicates that the request's authorization credentials
        #   identify a YouTube CMS user acting on behalf of the specified content owner,
        #   allowing partners that manage multiple channels to authenticate once and
        #   manage playlists for linked channels.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::YoutubeV3::Playlist] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::YoutubeV3::Playlist]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def update_playlist(part, playlist_object = nil, on_behalf_of_content_owner: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:put, 'youtube/v3/playlists', options)
          command.request_representation = Google::Apis::YoutubeV3::Playlist::Representation
          command.request_object = playlist_object
          command.response_representation = Google::Apis::YoutubeV3::Playlist::Representation
          command.response_class = Google::Apis::YoutubeV3::Playlist
          command.query['onBehalfOfContentOwner'] = on_behalf_of_content_owner unless on_behalf_of_content_owner.nil?
          command.query['part'] = part unless part.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Retrieves a list of search resources
        # @param [Array<String>, String] part
        #   The *part* parameter specifies a comma-separated list of one or more search
        #   resource properties that the API response will include. Set the parameter
        #   value to snippet.
        # @param [String] channel_id
        #   Filter on resources belonging to this channelId.
        # @param [String] channel_type
        #   Add a filter on the channel search.
        # @param [String] event_type
        #   Filter on the livestream status of the videos.
        # @param [Boolean] for_content_owner
        #   Search owned by a content owner.
        # @param [Boolean] for_developer
        #   Restrict the search to only retrieve videos uploaded using the project id of
        #   the authenticated user.
        # @param [Boolean] for_mine
        #   Search for the private videos of the authenticated user.
        # @param [String] location
        #   Filter on location of the video
        # @param [String] location_radius
        #   Filter on distance from the location (specified above).
        # @param [Fixnum] max_results
        #   The *maxResults* parameter specifies the maximum number of items that should
        #   be returned in the result set.
        # @param [String] on_behalf_of_content_owner
        #   *Note:* This parameter is intended exclusively for YouTube content partners.
        #   The *onBehalfOfContentOwner* parameter indicates that the request's
        #   authorization credentials identify a YouTube CMS user who is acting on behalf
        #   of the content owner specified in the parameter value. This parameter is
        #   intended for YouTube content partners that own and manage many different
        #   YouTube channels. It allows content owners to authenticate once and get access
        #   to all their video and channel data, without having to provide authentication
        #   credentials for each individual channel. The CMS account that the user
        #   authenticates with must be linked to the specified YouTube content owner.
        # @param [String] order
        #   Sort order of the results.
        # @param [String] page_token
        #   The *pageToken* parameter identifies a specific page in the result set that
        #   should be returned. In an API response, the nextPageToken and prevPageToken
        #   properties identify other pages that could be retrieved.
        # @param [String] published_after
        #   Filter on resources published after this date.
        # @param [String] published_before
        #   Filter on resources published before this date.
        # @param [String] q
        #   Textual search terms to match.
        # @param [String] region_code
        #   Display the content as seen by viewers in this country.
        # @param [String] relevance_language
        #   Return results relevant to this language.
        # @param [String] safe_search
        #   Indicates whether the search results should include restricted content as well
        #   as standard content.
        # @param [String] topic_id
        #   Restrict results to a particular topic.
        # @param [Array<String>, String] type
        #   Restrict results to a particular set of resource types.
        # @param [String] video_caption
        #   Filter on the presence of captions on the videos.
        # @param [String] video_category_id
        #   Filter on videos in a specific category.
        # @param [String] video_definition
        #   Filter on the definition of the videos.
        # @param [String] video_dimension
        #   Filter on 3d videos.
        # @param [String] video_duration
        #   Filter on the duration of the videos.
        # @param [String] video_embeddable
        #   Filter on embeddable videos.
        # @param [String] video_license
        #   Filter on the license of the videos.
        # @param [String] video_paid_product_placement
        # @param [String] video_syndicated
        #   Filter on syndicated videos.
        # @param [String] video_type
        #   Filter on videos of a specific type.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::YoutubeV3::SearchListsResponse] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::YoutubeV3::SearchListsResponse]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def list_searches(part, channel_id: nil, channel_type: nil, event_type: nil, for_content_owner: nil, for_developer: nil, for_mine: nil, location: nil, location_radius: nil, max_results: nil, on_behalf_of_content_owner: nil, order: nil, page_token: nil, published_after: nil, published_before: nil, q: nil, region_code: nil, relevance_language: nil, safe_search: nil, topic_id: nil, type: nil, video_caption: nil, video_category_id: nil, video_definition: nil, video_dimension: nil, video_duration: nil, video_embeddable: nil, video_license: nil, video_paid_product_placement: nil, video_syndicated: nil, video_type: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'youtube/v3/search', options)
          command.response_representation = Google::Apis::YoutubeV3::SearchListsResponse::Representation
          command.response_class = Google::Apis::YoutubeV3::SearchListsResponse
          command.query['channelId'] = channel_id unless channel_id.nil?
          command.query['channelType'] = channel_type unless channel_type.nil?
          command.query['eventType'] = event_type unless event_type.nil?
          command.query['forContentOwner'] = for_content_owner unless for_content_owner.nil?
          command.query['forDeveloper'] = for_developer unless for_developer.nil?
          command.query['forMine'] = for_mine unless for_mine.nil?
          command.query['location'] = location unless location.nil?
          command.query['locationRadius'] = location_radius unless location_radius.nil?
          command.query['maxResults'] = max_results unless max_results.nil?
          command.query['onBehalfOfContentOwner'] = on_behalf_of_content_owner unless on_behalf_of_content_owner.nil?
          command.query['order'] = order unless order.nil?
          command.query['pageToken'] = page_token unless page_token.nil?
          command.query['part'] = part unless part.nil?
          command.query['publishedAfter'] = published_after unless published_after.nil?
          command.query['publishedBefore'] = published_before unless published_before.nil?
          command.query['q'] = q unless q.nil?
          command.query['regionCode'] = region_code unless region_code.nil?
          command.query['relevanceLanguage'] = relevance_language unless relevance_language.nil?
          command.query['safeSearch'] = safe_search unless safe_search.nil?
          command.query['topicId'] = topic_id unless topic_id.nil?
          command.query['type'] = type unless type.nil?
          command.query['videoCaption'] = video_caption unless video_caption.nil?
          command.query['videoCategoryId'] = video_category_id unless video_category_id.nil?
          command.query['videoDefinition'] = video_definition unless video_definition.nil?
          command.query['videoDimension'] = video_dimension unless video_dimension.nil?
          command.query['videoDuration'] = video_duration unless video_duration.nil?
          command.query['videoEmbeddable'] = video_embeddable unless video_embeddable.nil?
          command.query['videoLicense'] = video_license unless video_license.nil?
          command.query['videoPaidProductPlacement'] = video_paid_product_placement unless video_paid_product_placement.nil?
          command.query['videoSyndicated'] = video_syndicated unless video_syndicated.nil?
          command.query['videoType'] = video_type unless video_type.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Deletes a subscription. If successful, this method returns an HTTP `204 No
        # Content` response with an empty body. For method-specific error responses, see
        # [subscriptions.delete errors](https://developers.google.com/youtube/data/
        # reference/rest/v3/errors#subscriptions_youtube.subscriptions.delete). For code
        # examples, see [subscriptions.delete code snippets](https://developers.google.
        # com/youtube/data/code_samples/code_snippets?method=subscriptions.delete).
        # @param [String] id
        #   Required. Identifies the YouTube subscription to delete, using the `id`
        #   property from a `subscription` resource. The authenticated user must own the
        #   subscription.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [NilClass] No result returned for this method
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [void]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def delete_subscription(id, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:delete, 'youtube/v3/subscriptions', options)
          command.query['id'] = id unless id.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Adds a subscription for the authenticated user's channel. In the `Subscription`
        # request body, `snippet.resourceId.channelId` is required to identify the
        # channel to subscribe to (omitting it or passing an invalid channel ID returns `
        # 404 publisherNotFound`), and `part` must include `snippet`. If specified, `
        # snippet.channelId` must match the authenticated user's channel ID. The
        # authenticated user must have a verified email address. YouTube doesn't persist
        # `contentDetails.activityType`; new subscriptions always include all public
        # activity. For method-specific error responses, see [subscriptions.insert
        # errors](https://developers.google.com/youtube/data/reference/rest/v3/errors#
        # subscriptions_youtube.subscriptions.insert). For code examples, see [
        # subscriptions.insert code snippets](https://developers.google.com/youtube/data/
        # code_samples/code_snippets?method=subscriptions.insert).
        # @param [Array<String>, String] part
        #   Required. The `part` parameter serves two purposes in this operation. It
        #   identifies the properties that the write operation sets as well as the
        #   properties that the API response includes. Valid values are `contentDetails`, `
        #   id`, `snippet`, and `subscriberSnippet`. Set `part` to include `snippet`,
        #   because the request body must contain the `snippet` object.
        # @param [Google::Apis::YoutubeV3::Subscription] subscription_object
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::YoutubeV3::Subscription] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::YoutubeV3::Subscription]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def insert_subscription(part, subscription_object = nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:post, 'youtube/v3/subscriptions', options)
          command.request_representation = Google::Apis::YoutubeV3::Subscription::Representation
          command.request_object = subscription_object
          command.response_representation = Google::Apis::YoutubeV3::Subscription::Representation
          command.response_class = Google::Apis::YoutubeV3::Subscription
          command.query['part'] = part unless part.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Returns subscription resources that match the API request criteria. Requests
        # that use `channelId` to retrieve public subscriptions don't require OAuth 2.0
        # authorization. Requests that use `id`, `mine`, `mySubscribers`, or `
        # myRecentSubscribers` require OAuth 2.0 authorization. For method-specific
        # error responses, see [subscriptions.list errors](https://developers.google.com/
        # youtube/data/reference/rest/v3/errors#subscriptions_youtube.subscriptions.list)
        # . For code examples, see [subscriptions.list code snippets](https://developers.
        # google.com/youtube/data/code_samples/code_snippets?method=subscriptions.list).
        # @param [Array<String>, String] part
        #   Required. Specifies a comma-separated list of one or more `subscription`
        #   resource properties that the API response includes. If the parameter
        #   identifies a property that contains child properties, the child properties are
        #   included in the response. For example, in a `subscription` resource, the `
        #   snippet` property contains other properties, such as a display title for the
        #   subscription. Setting `part=snippet` returns all of those nested properties.
        #   Valid values are `contentDetails`, `id`, `snippet`, and `subscriberSnippet`.
        # @param [String] channel_id
        #   Specifies a YouTube channel ID to return that channel's public subscriptions (
        #   or the authenticated user's subscriptions when matching the caller's channel).
        #   Requests for public subscriptions don't require OAuth 2.0 authorization.
        #   Specify exactly one filter parameter (`channelId`, `id`, `mine`, `
        #   myRecentSubscribers`, or `mySubscribers`).
        # @param [String] for_channel_id
        #   Specifies a comma-separated list of channel IDs. The API response includes
        #   only subscriptions matching those channels.
        # @param [Array<String>, String] id
        #   Specifies a comma-separated list of up to 50 YouTube subscription IDs to
        #   retrieve. Specify exactly one filter parameter (`channelId`, `id`, `mine`, `
        #   myRecentSubscribers`, or `mySubscribers`). Requires OAuth 2.0 authorization
        #   and returns only subscriptions belonging to the authenticated user (IDs
        #   belonging to other users are skipped).
        # @param [Fixnum] max_results
        #   Specifies the maximum number of items returned in the result set. Acceptable
        #   values are `0` to `50`, inclusive. The default value is `5`.
        # @param [Boolean] mine
        #   Set to `true` to retrieve a feed of the authenticated user's subscriptions (
        #   setting `false` fails with HTTP 400). Requires OAuth 2.0 authorization.
        #   Specify exactly one filter parameter (`channelId`, `id`, `mine`, `
        #   myRecentSubscribers`, or `mySubscribers`).
        # @param [Boolean] my_recent_subscribers
        #   Set to `true` to retrieve subscribers of the authenticated user who have made
        #   their subscriptions public, sorted in reverse chronological order (newest
        #   first), up to 1,000 results. Only `true` is supported. Requires OAuth 2.0
        #   authorization. Specify exactly one filter parameter (`channelId`, `id`, `mine`,
        #   `myRecentSubscribers`, or `mySubscribers`).
        # @param [Boolean] my_subscribers
        #   Set to `true` to retrieve subscribers of the authenticated user who have made
        #   their subscriptions public, sorted in reverse chronological order (newest
        #   first), up to 1,000 results. Only `true` is supported. Requires OAuth 2.0
        #   authorization. Specify exactly one filter parameter (`channelId`, `id`, `mine`,
        #   `myRecentSubscribers`, or `mySubscribers`).
        # @param [String] on_behalf_of_content_owner
        #   Intended exclusively for YouTube content partners. Indicates that the request'
        #   s authorization credentials identify a YouTube CMS user acting on behalf of
        #   the content owner specified in the parameter value. The CMS account that the
        #   user authenticates with must be linked to the specified YouTube content owner.
        #   Although the API validates content owner authorization (and requires `
        #   onBehalfOfContentOwnerChannel` when combined with `mine=true`), `subscriptions.
        #   list` doesn't support channel delegation and evaluates user-scoped filters (`
        #   mine`, `id`, `mySubscribers`, and `myRecentSubscribers`) against the
        #   authenticated user's account.
        # @param [String] on_behalf_of_content_owner_channel
        #   Intended exclusively for YouTube content partners and valid only in a properly
        #   [authorized request](https://developers.google.com/youtube/data/guides/
        #   authentication). Specifies a YouTube channel ID and can only be used together
        #   with `onBehalfOfContentOwner`, which is required when specifying this
        #   parameter. The authenticating CMS account must be linked to the specified
        #   content owner and have reader permissions on the specified channel. Although
        #   the API validates these permissions, `subscriptions.list` doesn't delegate
        #   subscription queries to the specified channel and evaluates user-scoped
        #   filters (`mine`, `id`, `mySubscribers`, and `myRecentSubscribers`) against the
        #   authenticated user's account.
        # @param [String] order
        #   Specifies how to sort returned subscriptions when listing the authenticated
        #   user's own subscriptions (`mine=true`, or `channelId` matching the caller);
        #   ignored for other filters. The default value is `relevance`. Valid values are `
        #   alphabetical` (sort alphabetically), `relevance` (sort by relevance), and `
        #   unread` (sort by order of activity).
        # @param [String] page_token
        #   Identifies a specific page in the result set to return (up to 1,000 reachable
        #   results). In an API response, the `nextPageToken` and `prevPageToken`
        #   properties identify other pages that can be retrieved.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::YoutubeV3::ListSubscriptionResponse] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::YoutubeV3::ListSubscriptionResponse]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def list_subscriptions(part, channel_id: nil, for_channel_id: nil, id: nil, max_results: nil, mine: nil, my_recent_subscribers: nil, my_subscribers: nil, on_behalf_of_content_owner: nil, on_behalf_of_content_owner_channel: nil, order: nil, page_token: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'youtube/v3/subscriptions', options)
          command.response_representation = Google::Apis::YoutubeV3::ListSubscriptionResponse::Representation
          command.response_class = Google::Apis::YoutubeV3::ListSubscriptionResponse
          command.query['channelId'] = channel_id unless channel_id.nil?
          command.query['forChannelId'] = for_channel_id unless for_channel_id.nil?
          command.query['id'] = id unless id.nil?
          command.query['maxResults'] = max_results unless max_results.nil?
          command.query['mine'] = mine unless mine.nil?
          command.query['myRecentSubscribers'] = my_recent_subscribers unless my_recent_subscribers.nil?
          command.query['mySubscribers'] = my_subscribers unless my_subscribers.nil?
          command.query['onBehalfOfContentOwner'] = on_behalf_of_content_owner unless on_behalf_of_content_owner.nil?
          command.query['onBehalfOfContentOwnerChannel'] = on_behalf_of_content_owner_channel unless on_behalf_of_content_owner_channel.nil?
          command.query['order'] = order unless order.nil?
          command.query['pageToken'] = page_token unless page_token.nil?
          command.query['part'] = part unless part.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Lists Super Chat and Super Sticker events for a channel's live streams.
        # Initial requests without a `pageToken` return up to `maxResults` (default `5`,
        # maximum `50`) recent events from the previous 30 days, ordered from newest to
        # oldest, and set `nextPageToken` to poll for newer events. Continuation
        # requests with a `pageToken` select the oldest unreturned events newer than the
        # token timestamp from the 50 most recent events so pages advance
        # chronologically, while items within each page are ordered from newest to
        # oldest. If more than 50 events newer than the token exist, older unreturned
        # events are skipped. Removed events and events from blocked users are omitted.
        # For method-specific error responses, see [superChatEvents.list errors](https://
        # developers.google.com/youtube/data/reference/rest/v3/errors#
        # superChatEvents_youtube.superChatEvents.list). For code examples, see [
        # superChatEvents.list code snippets](https://developers.google.com/youtube/data/
        # code_samples/code_snippets?method=superChatEvents.list).
        # @param [Array<String>, String] part
        #   Required. Specifies the `superChatEvent` resource parts that the API response
        #   includes. Supported values are `id` and `snippet`. Both `id` and `snippet` are
        #   always returned in the response regardless of which supported value is
        #   requested. Other values return an `unknownPart` error.
        # @param [String] hl
        #   Specifies the language used to format `snippet.displayString` and localize `
        #   snippet.superStickerMetadata.altText`. The value must be a language code
        #   included in the list returned by the [`i18nLanguages.list`](https://developers.
        #   google.com/youtube/data/reference/rest/v3/i18nLanguages/list) method. The
        #   default value is `en-US`, which formats display strings using English
        #   conventions (for example, `$1.00` rather than `1,00 $`).
        # @param [Fixnum] max_results
        #   Specifies the maximum number of items returned in the result set. Acceptable
        #   values are `1` to `50`, inclusive. The default value is `5`.
        # @param [String] page_token
        #   Identifies a specific page in the result set to return. In an API response,
        #   the `nextPageToken` property identifies the next page of newer events that can
        #   be retrieved.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::YoutubeV3::SuperChatEventListResponse] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::YoutubeV3::SuperChatEventListResponse]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def list_super_chat_events(part, hl: nil, max_results: nil, page_token: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'youtube/v3/superChatEvents', options)
          command.response_representation = Google::Apis::YoutubeV3::SuperChatEventListResponse::Representation
          command.response_class = Google::Apis::YoutubeV3::SuperChatEventListResponse
          command.query['hl'] = hl unless hl.nil?
          command.query['maxResults'] = max_results unless max_results.nil?
          command.query['pageToken'] = page_token unless page_token.nil?
          command.query['part'] = part unless part.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # POST method.
        # @param [Array<String>, String] part
        # @param [Google::Apis::YoutubeV3::TestItem] test_item_object
        # @param [String] external_channel_id
        # @param [String] on_behalf_of_content_owner_channel
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::YoutubeV3::TestItem] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::YoutubeV3::TestItem]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def insert_test(part, test_item_object = nil, external_channel_id: nil, on_behalf_of_content_owner_channel: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:post, 'youtube/v3/tests', options)
          command.request_representation = Google::Apis::YoutubeV3::TestItem::Representation
          command.request_object = test_item_object
          command.response_representation = Google::Apis::YoutubeV3::TestItem::Representation
          command.response_class = Google::Apis::YoutubeV3::TestItem
          command.query['externalChannelId'] = external_channel_id unless external_channel_id.nil?
          command.query['onBehalfOfContentOwnerChannel'] = on_behalf_of_content_owner_channel unless on_behalf_of_content_owner_channel.nil?
          command.query['part'] = part unless part.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Deletes a resource.
        # @param [String] linking_token
        #   Delete the partner links with the given linking token.
        # @param [String] type
        #   Type of the link to be deleted.
        # @param [String] external_channel_id
        #   Channel ID to which changes should be applied, for delegation.
        # @param [Array<String>, String] part
        #   Do not use. Required for compatibility.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [NilClass] No result returned for this method
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [void]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def delete_third_party_link(linking_token, type, external_channel_id: nil, part: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:delete, 'youtube/v3/thirdPartyLinks', options)
          command.query['externalChannelId'] = external_channel_id unless external_channel_id.nil?
          command.query['linkingToken'] = linking_token unless linking_token.nil?
          command.query['part'] = part unless part.nil?
          command.query['type'] = type unless type.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Inserts a new resource into this collection.
        # @param [Array<String>, String] part
        #   The *part* parameter specifies the thirdPartyLink resource parts that the API
        #   request and response will include. Supported values are linkingToken, status,
        #   and snippet.
        # @param [Google::Apis::YoutubeV3::ThirdPartyLink] third_party_link_object
        # @param [String] external_channel_id
        #   Channel ID to which changes should be applied, for delegation.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::YoutubeV3::ThirdPartyLink] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::YoutubeV3::ThirdPartyLink]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def insert_third_party_link(part, third_party_link_object = nil, external_channel_id: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:post, 'youtube/v3/thirdPartyLinks', options)
          command.request_representation = Google::Apis::YoutubeV3::ThirdPartyLink::Representation
          command.request_object = third_party_link_object
          command.response_representation = Google::Apis::YoutubeV3::ThirdPartyLink::Representation
          command.response_class = Google::Apis::YoutubeV3::ThirdPartyLink
          command.query['externalChannelId'] = external_channel_id unless external_channel_id.nil?
          command.query['part'] = part unless part.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Retrieves a list of resources, possibly filtered.
        # @param [Array<String>, String] part
        #   The *part* parameter specifies the thirdPartyLink resource parts that the API
        #   response will include. Supported values are linkingToken, status, and snippet.
        # @param [String] external_channel_id
        #   Channel ID to which changes should be applied, for delegation.
        # @param [String] linking_token
        #   Get a third party link with the given linking token.
        # @param [String] type
        #   Get a third party link of the given type.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::YoutubeV3::ThirdPartyLinkListResponse] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::YoutubeV3::ThirdPartyLinkListResponse]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def list_third_party_links(part, external_channel_id: nil, linking_token: nil, type: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'youtube/v3/thirdPartyLinks', options)
          command.response_representation = Google::Apis::YoutubeV3::ThirdPartyLinkListResponse::Representation
          command.response_class = Google::Apis::YoutubeV3::ThirdPartyLinkListResponse
          command.query['externalChannelId'] = external_channel_id unless external_channel_id.nil?
          command.query['linkingToken'] = linking_token unless linking_token.nil?
          command.query['part'] = part unless part.nil?
          command.query['type'] = type unless type.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Updates an existing resource.
        # @param [Array<String>, String] part
        #   The *part* parameter specifies the thirdPartyLink resource parts that the API
        #   request and response will include. Supported values are linkingToken, status,
        #   and snippet.
        # @param [Google::Apis::YoutubeV3::ThirdPartyLink] third_party_link_object
        # @param [String] external_channel_id
        #   Channel ID to which changes should be applied, for delegation.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::YoutubeV3::ThirdPartyLink] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::YoutubeV3::ThirdPartyLink]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def update_third_party_link(part, third_party_link_object = nil, external_channel_id: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:put, 'youtube/v3/thirdPartyLinks', options)
          command.request_representation = Google::Apis::YoutubeV3::ThirdPartyLink::Representation
          command.request_object = third_party_link_object
          command.response_representation = Google::Apis::YoutubeV3::ThirdPartyLink::Representation
          command.response_class = Google::Apis::YoutubeV3::ThirdPartyLink
          command.query['externalChannelId'] = external_channel_id unless external_channel_id.nil?
          command.query['part'] = part unless part.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Uploads a custom video thumbnail to YouTube and sets it for a video, including
        # YouTube Shorts. When uploading a custom thumbnail for a YouTube Short, call
        # this method only after the video finishes processing (when [`processingDetails.
        # processingStatus`](https://developers.google.com/youtube/data/reference/rest/
        # v3/videos#Video.FIELDS.processing_details) is `succeeded`). If called before
        # video processing is complete, the custom thumbnail might not be applied to the
        # Short. This method requires a media upload: send the raw binary image data as
        # the media payload to the `/upload` URI. No JSON metadata body (`
        # ThumbnailDetails`) is accepted; the empty **Request body** section applies
        # only to JSON metadata, not the binary media upload. Uploaded files must meet
        # the following requirements: * **Maximum file size:** 50 MiB (2 MiB for `Movies`
        # category videos; minimum 4 bytes). Uploads larger than 50 MiB return HTTP 413
        # `uploadTooLarge`; uploads smaller than 4 bytes or larger than 2 MiB for `
        # Movies` videos return HTTP 400 `invalidImage`. * **Accepted media MIME types:**
        # `image/jpeg`, `image/png`, `application/octet-stream` For method-specific
        # error responses, see [thumbnails.set errors](https://developers.google.com/
        # youtube/data/reference/rest/v3/errors#thumbnails_youtube.thumbnails.set). For
        # code examples, see [thumbnails.set code snippets](https://developers.google.
        # com/youtube/data/code_samples/code_snippets?method=thumbnails.set).
        # @param [String] video_id
        #   Required. The `videoId` parameter specifies a YouTube video ID for which the
        #   custom video thumbnail is being provided.
        # @param [String] on_behalf_of_content_owner
        #   This parameter is intended exclusively for YouTube content partners. The `
        #   onBehalfOfContentOwner` parameter indicates that the request's authorization
        #   credentials identify a YouTube CMS user who is acting on behalf of the content
        #   owner specified in the parameter value. This parameter is intended for YouTube
        #   content partners that own and manage many different YouTube channels. It
        #   allows content owners to authenticate once and get access to all their video
        #   and channel data, without having to provide authentication credentials for
        #   each individual channel. The CMS account that the user authenticates with must
        #   be linked to the specified YouTube content owner.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [IO, String] upload_source
        #   IO stream or filename containing content to upload
        # @param [String] content_type
        #   Content type of the uploaded content.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::YoutubeV3::SetThumbnailResponse] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::YoutubeV3::SetThumbnailResponse]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def set_thumbnail(video_id, on_behalf_of_content_owner: nil, fields: nil, quota_user: nil, upload_source: nil, content_type: nil, options: nil, &block)
          if upload_source.nil?
            command = make_simple_command(:post, 'youtube/v3/thumbnails/set', options)
          else
            command = make_upload_command(:post, 'youtube/v3/thumbnails/set', options)
            command.upload_source = upload_source
            command.upload_content_type = content_type
          end
          command.response_representation = Google::Apis::YoutubeV3::SetThumbnailResponse::Representation
          command.response_class = Google::Apis::YoutubeV3::SetThumbnailResponse
          command.query['onBehalfOfContentOwner'] = on_behalf_of_content_owner unless on_behalf_of_content_owner.nil?
          command.query['videoId'] = video_id unless video_id.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Retrieves a list of reasons that can be used to report abusive videos. For
        # error responses, see [videoAbuseReportReasons.list errors](https://developers.
        # google.com/youtube/data/reference/rest/v3/errors#
        # videoAbuseReportReasons_youtube.videoAbuseReportReasons.list). For code
        # examples, see [videoAbuseReportReasons.list code snippets](https://developers.
        # google.com/youtube/data/code_samples/code_snippets?method=
        # videoAbuseReportReasons.list).
        # @param [Array<String>, String] part
        #   Required. Specifies the `videoAbuseReportReason` resource parts that the API
        #   response includes. Supported values are `id` and `snippet`. Setting `part=
        #   snippet` also includes the `id` property in each returned resource. To request
        #   multiple parts, pass repeated `part` query parameters (for example, `part=id&
        #   part=snippet`) rather than a comma-separated list.
        # @param [String] hl
        #   Specifies the language used for text values in the API response. The default
        #   value is `en-US`. Specify a hyphenated language code supported by YouTube,
        #   such as `en-US`, `es`, or `fr` (available from the [`i18nLanguages.list`](
        #   https://developers.google.com/youtube/data/reference/rest/v3/i18nLanguages/
        #   list) method). Unsupported language codes return an HTTP 400 error; underscore
        #   locale identifiers such as `fr_FR` fall back to English (`en-US`).
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::YoutubeV3::ListVideoAbuseReportReasonResponse] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::YoutubeV3::ListVideoAbuseReportReasonResponse]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def list_video_abuse_report_reasons(part, hl: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'youtube/v3/videoAbuseReportReasons', options)
          command.response_representation = Google::Apis::YoutubeV3::ListVideoAbuseReportReasonResponse::Representation
          command.response_class = Google::Apis::YoutubeV3::ListVideoAbuseReportReasonResponse
          command.query['hl'] = hl unless hl.nil?
          command.query['part'] = part unless part.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Returns a list of categories that can be associated with YouTube videos.
        # Requests don't require OAuth 2.0 authorization; an API key is sufficient. For
        # error responses, see [videoCategories.list errors](https://developers.google.
        # com/youtube/data/reference/rest/v3/errors#videoCategories_youtube.
        # videoCategories.list). For code examples, see [videoCategories.list code
        # snippets](https://developers.google.com/youtube/data/code_samples/
        # code_snippets?method=videoCategories.list).
        # @param [Array<String>, String] part
        #   Required. Specifies the `videoCategory` resource properties that the API
        #   response includes. Valid values are `id` and `snippet` (the response includes `
        #   snippet` even when only `id` is specified).
        # @param [String] hl
        #   Specifies the language used for text values in the API response, such as `
        #   snippet.title`. Supported values are the language codes returned by [`
        #   i18nLanguages.list`](https://developers.google.com/youtube/data/reference/rest/
        #   v3/i18nLanguages/list). The default value is `en-US`.
        # @param [Array<String>, String] id
        #   Specifies a comma-separated list of video category IDs for the resources to
        #   retrieve (without spaces around commas), or specify `id` multiple times (up to
        #   50 IDs by default). Specify exactly one filter parameter (`id` or `regionCode`)
        #   . Unrecognized category IDs are omitted from the response.
        # @param [String] region_code
        #   Instructs the API to return the list of video categories available in the
        #   specified country. The parameter value is an [ISO 3166-1 alpha-2](https://en.
        #   wikipedia.org/wiki/ISO_3166-1_alpha-2) country code. Specify exactly one
        #   filter parameter (`id` or `regionCode`).
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::YoutubeV3::ListVideoCategoryResponse] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::YoutubeV3::ListVideoCategoryResponse]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def list_video_categories(part, hl: nil, id: nil, region_code: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'youtube/v3/videoCategories', options)
          command.response_representation = Google::Apis::YoutubeV3::ListVideoCategoryResponse::Representation
          command.response_class = Google::Apis::YoutubeV3::ListVideoCategoryResponse
          command.query['hl'] = hl unless hl.nil?
          command.query['id'] = id unless id.nil?
          command.query['part'] = part unless part.nil?
          command.query['regionCode'] = region_code unless region_code.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Returns the trainability status of a video. Calling this method doesn't
        # require authentication, an API key, or YouTube Data API quota units.
        # Authenticated requests are also accepted. If the requested video isn't found
        # or isn't accessible, the API returns HTTP 200 with `permitted` set to `["None"]
        # `. For method-specific error responses, see [videoTrainability.get errors](
        # https://developers.google.com/youtube/data/reference/rest/v3/errors#
        # videoTrainability_youtube.videoTrainability.get).
        # @param [String] id
        #   The ID of the video to retrieve. You must provide a video ID.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::YoutubeV3::VideoTrainability] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::YoutubeV3::VideoTrainability]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def get_video_trainability(id: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'youtube/v3/videoTrainability', options)
          command.response_representation = Google::Apis::YoutubeV3::VideoTrainability::Representation
          command.response_class = Google::Apis::YoutubeV3::VideoTrainability
          command.query['id'] = id unless id.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Retrieves a batch of video statistics for the specified video IDs. This method
        # isn't atomic; invalid, missing, or inaccessible video IDs are omitted from `
        # items` rather than failing the batch. **Authorization:** Public video queries
        # work with an API key. OAuth 2.0 authorization is required for non-public
        # videos and `onBehalfOfContentOwner`. **Quota impact:** A call to this method
        # uses the dedicated Video Batch Get Stats quota bucket (`1` unit per call, with
        # default limits of `10,000` calls per day and `600` calls per minute per
        # project). For error responses, see [YouTube Data API errors](https://
        # developers.google.com/youtube/data/reference/rest/v3/errors).
        # @param [Array<String>, String] id
        #   Required. Specifies a comma-separated list (or repeated query parameters) of
        #   YouTube video IDs. The number of IDs specified can't exceed 50. Invalid or
        #   inaccessible video IDs are omitted from `items`.
        # @param [String] on_behalf_of_content_owner
        #   Optional. Indicates that the request's authorization credentials identify a
        #   YouTube CMS user who is acting on behalf of the content owner specified in the
        #   parameter value. This parameter can only be used in a properly authorized
        #   request and is intended exclusively for YouTube content partners. It allows
        #   content owners that own and manage multiple YouTube channels to authenticate
        #   once and access their video and channel data without providing separate
        #   authentication credentials for each individual channel. The CMS account that
        #   the user authenticates with must be linked to the specified YouTube content
        #   owner.
        # @param [Array<String>, String] part
        #   Required. Specifies a comma-separated list of one or more `videoStat` resource
        #   properties that the API response includes. Valid values are `contentDetails`, `
        #   id`, `snippet`, and `statistics`.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::YoutubeV3::BatchGetStatsResponse] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::YoutubeV3::BatchGetStatsResponse]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def batch_video_get_stats(id: nil, on_behalf_of_content_owner: nil, part: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'youtube/v3/videos:batchGetStats', options)
          command.response_representation = Google::Apis::YoutubeV3::BatchGetStatsResponse::Representation
          command.response_class = Google::Apis::YoutubeV3::BatchGetStatsResponse
          command.query['id'] = id unless id.nil?
          command.query['onBehalfOfContentOwner'] = on_behalf_of_content_owner unless on_behalf_of_content_owner.nil?
          command.query['part'] = part unless part.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Deletes a YouTube video. If successful, this method returns an HTTP `204 No
        # Content` response with an empty body. For method-specific error responses, see
        # [videos.delete errors](https://developers.google.com/youtube/data/reference/
        # rest/v3/errors#videos_youtube.videos.delete). For code examples, see [videos.
        # delete code snippets](https://developers.google.com/youtube/data/code_samples/
        # code_snippets?method=videos.delete).
        # @param [String] id
        #   Required. Specifies the YouTube video ID for the resource that is being
        #   deleted.
        # @param [String] on_behalf_of_content_owner
        #   Indicates that the request's authorization credentials identify a YouTube CMS
        #   user who is acting on behalf of the content owner specified in the parameter
        #   value. This parameter can only be used in a properly authorized request and is
        #   intended exclusively for YouTube content partners. It allows content owners
        #   that own and manage multiple YouTube channels to authenticate once and access
        #   their video and channel data without providing separate authentication
        #   credentials for each individual channel. The CMS account that the user
        #   authenticates with must be linked to the specified YouTube content owner.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [NilClass] No result returned for this method
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [void]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def delete_video(id, on_behalf_of_content_owner: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:delete, 'youtube/v3/videos', options)
          command.query['id'] = id unless id.nil?
          command.query['onBehalfOfContentOwner'] = on_behalf_of_content_owner unless on_behalf_of_content_owner.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Retrieves the ratings that the authorized user gave to a list of specified
        # videos. For general error responses, see [General errors](https://developers.
        # google.com/youtube/data/reference/rest/v3/errors#general). For code examples,
        # see [videos.getRating code snippets](https://developers.google.com/youtube/
        # data/code_samples/code_snippets?method=videos.getRating).
        # @param [Array<String>, String] id
        #   Required. Specifies a comma-separated list (or repeated query parameters) of
        #   up to 50 YouTube video IDs for which you are retrieving rating data. Invalid
        #   video IDs are silently omitted from `items`.
        # @param [String] on_behalf_of_content_owner
        #   *Note:* This parameter is intended exclusively for YouTube content partners.
        #   The *onBehalfOfContentOwner* parameter indicates that the request's
        #   authorization credentials identify a YouTube CMS user who is acting on behalf
        #   of the content owner specified in the parameter value. This parameter is
        #   intended for YouTube content partners that own and manage many different
        #   YouTube channels. It allows content owners to authenticate once and get access
        #   to all their video and channel data, without having to provide authentication
        #   credentials for each individual channel. The CMS account that the user
        #   authenticates with must be linked to the specified YouTube content owner.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::YoutubeV3::GetVideoRatingResponse] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::YoutubeV3::GetVideoRatingResponse]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def get_video_rating(id, on_behalf_of_content_owner: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'youtube/v3/videos/getRating', options)
          command.response_representation = Google::Apis::YoutubeV3::GetVideoRatingResponse::Representation
          command.response_class = Google::Apis::YoutubeV3::GetVideoRatingResponse
          command.query['id'] = id unless id.nil?
          command.query['onBehalfOfContentOwner'] = on_behalf_of_content_owner unless on_behalf_of_content_owner.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Uploads a video to YouTube and optionally sets the video's metadata. This
        # method requires a media upload using the Upload URI; metadata-only requests
        # fail with `400 badRequest`. Uploaded files must conform to these constraints: *
        # **Maximum file size:** `256 GiB` (about 275 GB) * **Accepted media MIME types:
        # ** `video/*`, `application/octet-stream` Every part included in the `Video`
        # request body must also appear in the `part` query parameter. No request body
        # properties are required: omitted `snippet.title` defaults to the `Slug` HTTP
        # header or `"unknown"`, omitted `snippet.categoryId` uses the default category,
        # and omitted `status.privacyStatus` defaults to `public`. Writable parts are `
        # brandPartner`, `localizations`, `paidProductPlacementDetails`, `
        # recordingDetails`, `snippet`, and `status`. Within those parts, fields marked `
        # Output only.` on the [`Video`](https://developers.google.com/youtube/data/
        # reference/rest/v3/videos#Video) resource can't be set. **Quota impact:** A
        # call to this method uses the dedicated Video Uploads [quota bucket](https://
        # developers.google.com/youtube/data/determine_quota_cost) (`1` unit per call,
        # with default limits of `100` uploads per day and `100` per minute per project).
        # For method-specific error responses, see [videos.insert errors](https://
        # developers.google.com/youtube/data/reference/rest/v3/errors#videos_youtube.
        # videos.insert). For code examples, see [videos.insert code snippets](https://
        # developers.google.com/youtube/data/code_samples/code_snippets?method=videos.
        # insert).
        # @param [Array<String>, String] part
        #   Required. Serves two purposes in this operation: it identifies the properties
        #   that the write operation sets as well as the properties that the API response
        #   includes. Accepted values are `brandPartner`, `contentDetails`, `id`, `
        #   liveStreamingDetails`, `localizations`, `paidProductPlacementDetails`, `player`
        #   , `recordingDetails`, `snippet`, `statistics`, and `status`. Parts that don't
        #   contain writable values (such as `statistics`) are still included in the API
        #   response when specified. Passing `fileDetails`, `processingDetails`, `
        #   suggestions`, or `topicDetails` returns `400 unexpectedPart`.
        # @param [Google::Apis::YoutubeV3::Video] video_object
        # @param [Boolean] auto_levels
        #   Should auto-levels be applied to the upload.
        # @param [Boolean] notify_subscribers
        #   Indicates whether YouTube should notify channel subscribers about the new
        #   video. Set to `true` (default) to notify subscribers, or `false` to suppress
        #   notifications.
        # @param [String] on_behalf_of_content_owner
        #   Indicates that the request's authorization credentials identify a YouTube CMS
        #   user who is acting on behalf of the content owner specified in the parameter
        #   value. This parameter can only be used in a properly authorized request and is
        #   intended exclusively for YouTube content partners. You must also specify `
        #   onBehalfOfContentOwnerChannel` when using this parameter with `videos.insert`.
        #   The CMS account that the user authenticates with must be linked to the
        #   specified YouTube content owner.
        # @param [String] on_behalf_of_content_owner_channel
        #   Specifies the YouTube channel ID of the channel to which a video is being
        #   added. This parameter can only be used in a properly [authorized request](
        #   https://developers.google.com/youtube/data/guides/authentication) and is
        #   intended exclusively for YouTube content partners. This parameter is required
        #   when `onBehalfOfContentOwner` is set, and can only be used in conjunction with
        #   that parameter. The request must be authorized using a CMS account linked to
        #   the content owner specified by `onBehalfOfContentOwner`, and the channel
        #   specified by `onBehalfOfContentOwnerChannel` must also be linked to that
        #   content owner.
        # @param [Boolean] stabilize
        #   Should stabilize be applied to the upload.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [IO, String] upload_source
        #   IO stream or filename containing content to upload
        # @param [String] content_type
        #   Content type of the uploaded content.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::YoutubeV3::Video] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::YoutubeV3::Video]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def insert_video(part, video_object = nil, auto_levels: nil, notify_subscribers: nil, on_behalf_of_content_owner: nil, on_behalf_of_content_owner_channel: nil, stabilize: nil, fields: nil, quota_user: nil, upload_source: nil, content_type: nil, options: nil, &block)
          if upload_source.nil?
            command = make_simple_command(:post, 'youtube/v3/videos', options)
          else
            command = make_upload_command(:post, 'youtube/v3/videos', options)
            command.upload_source = upload_source
            command.upload_content_type = content_type
          end
          command.request_representation = Google::Apis::YoutubeV3::Video::Representation
          command.request_object = video_object
          command.response_representation = Google::Apis::YoutubeV3::Video::Representation
          command.response_class = Google::Apis::YoutubeV3::Video
          command.query['autoLevels'] = auto_levels unless auto_levels.nil?
          command.query['notifySubscribers'] = notify_subscribers unless notify_subscribers.nil?
          command.query['onBehalfOfContentOwner'] = on_behalf_of_content_owner unless on_behalf_of_content_owner.nil?
          command.query['onBehalfOfContentOwnerChannel'] = on_behalf_of_content_owner_channel unless on_behalf_of_content_owner_channel.nil?
          command.query['part'] = part unless part.nil?
          command.query['stabilize'] = stabilize unless stabilize.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Returns a list of videos that match the API request parameters. **
        # Authorization:** Public video queries using `id` or `chart` work with an API
        # key. OAuth 2.0 authorization is required for `myRating`, private videos, the `
        # brandPartner` part, owner-only parts (`fileDetails`, `processingDetails`, and `
        # suggestions`), and `onBehalfOfContentOwner`. For method-specific error
        # responses, see [videos.list errors](https://developers.google.com/youtube/data/
        # reference/rest/v3/errors#videos_youtube.videos.list). For code examples, see [
        # videos.list code snippets](https://developers.google.com/youtube/data/
        # code_samples/code_snippets?method=videos.list).
        # @param [Array<String>, String] part
        #   Required. Specifies a comma-separated list of one or more `video` resource
        #   properties that the API response includes. Valid values are `brandPartner`, `
        #   contentDetails`, `fileDetails`, `id`, `liveStreamingDetails`, `localizations`,
        #   `paidProductPlacementDetails`, `player`, `processingDetails`, `
        #   recordingDetails`, `snippet`, `statistics`, `status`, `suggestions`, and `
        #   topicDetails`.
        # @param [String] chart
        #   Identifies the chart that you want to retrieve. Specify exactly one of `chart`,
        #   `id`, or `myRating`. Set to `mostPopular` to return the most popular videos
        #   for the specified `regionCode` and `videoCategoryId`.
        # @param [String] hl
        #   Specifies the localization language for metadata in `snippet.localized`. The
        #   value must be a language code from [`i18nLanguages.list`](https://developers.
        #   google.com/youtube/data/reference/rest/v3/i18nLanguages/list) (for example, `
        #   en-GB` or `es-419`; see [`i18nLanguages`](https://developers.google.com/
        #   youtube/data/reference/rest/v3/i18nLanguages)). Falls back to default-language
        #   metadata if no localization exists.
        # @param [Array<String>, String] id
        #   Specifies a comma-separated list of YouTube video IDs (up to 50 IDs per
        #   request). Specify exactly one of `chart`, `id`, or `myRating`. Invalid or
        #   inaccessible video IDs are omitted from `items`.
        # @param [String] locale
        # @param [Fixnum] max_height
        #   Specifies the maximum height in pixels of the embedded player returned in the `
        #   player.embedHtml` property. Acceptable values are 72 to 8192, inclusive. If
        #   both `maxWidth` and `maxHeight` are specified, the embedded player might be
        #   shorter than `maxHeight` to preserve the video's aspect ratio.
        # @param [Fixnum] max_results
        #   Specifies the maximum number of items returned in the result set. Acceptable
        #   values are `1` to `50`, inclusive. The default value is `5`. Supported with `
        #   myRating` and `chart`; ignored when using `id`.
        # @param [Fixnum] max_width
        #   Specifies the maximum width in pixels of the embedded player returned in the `
        #   player.embedHtml` property. Acceptable values are 72 to 8192, inclusive. If
        #   both `maxWidth` and `maxHeight` are specified, the embedded player might be
        #   narrower than `maxWidth` to preserve the video's aspect ratio.
        # @param [String] my_rating
        #   Returns videos rated `like` or `dislike` by the authenticated user. Specify
        #   exactly one of `chart`, `id`, or `myRating`. Requires OAuth 2.0 authorization.
        #   Setting this parameter to `none` skips the rating lookup and returns an empty `
        #   items` list. Pagination stops at 1,000 videos even if `pageInfo.totalResults`
        #   is higher.
        # @param [String] on_behalf_of_content_owner
        #   Indicates that the request's authorization credentials identify a YouTube CMS
        #   user who is acting on behalf of the content owner specified in the parameter
        #   value. This parameter can only be used in a properly authorized request and is
        #   intended exclusively for YouTube content partners. It allows content owners
        #   that own and manage multiple YouTube channels to authenticate once and access
        #   their video and channel data without providing separate authentication
        #   credentials for each individual channel. The CMS account that the user
        #   authenticates with must be linked to the specified YouTube content owner.
        # @param [String] page_token
        #   Identifies a specific page in the result set to return. In an API response, `
        #   nextPageToken` and `prevPageToken` identify other pages that can be retrieved.
        #   Supported with `myRating` and `chart`; not supported with `id`.
        # @param [String] region_code
        #   Instructs the API to return a chart specific to the specified ISO 3166-1 alpha-
        #   2 country code. Use only with `chart`; the default value is `"US"`.
        # @param [String] video_category_id
        #   Identifies the [video category](https://developers.google.com/youtube/data/
        #   reference/rest/v3/videoCategories) for which the chart should be retrieved.
        #   Use only with `chart`; the default value is `"0"`, which doesn't restrict the
        #   chart to a category.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::YoutubeV3::ListVideosResponse] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::YoutubeV3::ListVideosResponse]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def list_videos(part, chart: nil, hl: nil, id: nil, locale: nil, max_height: nil, max_results: nil, max_width: nil, my_rating: nil, on_behalf_of_content_owner: nil, page_token: nil, region_code: nil, video_category_id: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'youtube/v3/videos', options)
          command.response_representation = Google::Apis::YoutubeV3::ListVideosResponse::Representation
          command.response_class = Google::Apis::YoutubeV3::ListVideosResponse
          command.query['chart'] = chart unless chart.nil?
          command.query['hl'] = hl unless hl.nil?
          command.query['id'] = id unless id.nil?
          command.query['locale'] = locale unless locale.nil?
          command.query['maxHeight'] = max_height unless max_height.nil?
          command.query['maxResults'] = max_results unless max_results.nil?
          command.query['maxWidth'] = max_width unless max_width.nil?
          command.query['myRating'] = my_rating unless my_rating.nil?
          command.query['onBehalfOfContentOwner'] = on_behalf_of_content_owner unless on_behalf_of_content_owner.nil?
          command.query['pageToken'] = page_token unless page_token.nil?
          command.query['part'] = part unless part.nil?
          command.query['regionCode'] = region_code unless region_code.nil?
          command.query['videoCategoryId'] = video_category_id unless video_category_id.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Adds a like or dislike rating to a video or removes a rating from a video.
        # Rating a video through the API doesn't affect the video's public like or
        # dislike count; it records the authenticated user's personal rating and updates
        # the user's Likes playlist. If successful, this method returns an HTTP `204 No
        # Content` response with an empty body. For method-specific error responses, see
        # [videos.rate errors](https://developers.google.com/youtube/data/reference/rest/
        # v3/errors#videos_youtube.videos.rate). For code examples, see [videos.rate
        # code snippets](https://developers.google.com/youtube/data/code_samples/
        # code_snippets?method=videos.rate).
        # @param [String] id
        #   Required. Specifies the YouTube video ID of the video that is being rated or
        #   having its rating removed.
        # @param [String] rating
        #   Required. Specifies the rating to record: `like` or `dislike` to set a rating,
        #   or `none` to remove any rating the authenticated user previously set for the
        #   video.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [NilClass] No result returned for this method
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [void]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def rate_video(id, rating, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:post, 'youtube/v3/videos/rate', options)
          command.query['id'] = id unless id.nil?
          command.query['rating'] = rating unless rating.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Reports a video for containing abusive content. If successful, this method
        # returns an HTTP `204 No Content` response with an empty body. For method-
        # specific error responses, see [videos.reportAbuse errors](https://developers.
        # google.com/youtube/data/reference/rest/v3/errors#videos_youtube.videos.
        # reportAbuse).
        # @param [Google::Apis::YoutubeV3::VideoAbuseReport] video_abuse_report_object
        # @param [String] on_behalf_of_content_owner
        #   *Note:* This parameter is intended exclusively for YouTube content partners.
        #   The *onBehalfOfContentOwner* parameter indicates that the request's
        #   authorization credentials identify a YouTube CMS user who is acting on behalf
        #   of the content owner specified in the parameter value. This parameter is
        #   intended for YouTube content partners that own and manage many different
        #   YouTube channels. It allows content owners to authenticate once and get access
        #   to all their video and channel data, without having to provide authentication
        #   credentials for each individual channel. The CMS account that the user
        #   authenticates with must be linked to the specified YouTube content owner.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [NilClass] No result returned for this method
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [void]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def report_video_abuse(video_abuse_report_object = nil, on_behalf_of_content_owner: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:post, 'youtube/v3/videos/reportAbuse', options)
          command.request_representation = Google::Apis::YoutubeV3::VideoAbuseReport::Representation
          command.request_object = video_abuse_report_object
          command.query['onBehalfOfContentOwner'] = on_behalf_of_content_owner unless on_behalf_of_content_owner.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Updates a video's metadata. In the `Video` request body, `id` is required, and
        # every part included in the body must also appear in the `part` query parameter.
        # When `part` includes `snippet` and `snippet` is updated, both `snippet.title`
        # and `snippet.categoryId` are required. Updating `snippet.title` is blocked
        # while a Title Test & Compare experiment is active. Writable parts are `
        # brandPartner`, `localizations`, `paidProductPlacementDetails`, `
        # recordingDetails`, `snippet`, and `status`. Within those parts, fields marked `
        # Output only.` on the [`Video`](https://developers.google.com/youtube/data/
        # reference/rest/v3/videos#Video) resource can't be set. When updating a part,
        # omitted properties such as `snippet.description` and `snippet.tags` are
        # cleared, `snippet.defaultAudioLanguage` resets to `"en-US"`, `status.
        # embeddable` and `status.publicStatsViewable` reset to `false`, `status.license`
        # resets to `youtube`, and including `brandPartner` in `part` with an empty or
        # omitted `brandPartner` object removes an existing brand partner link. Omitting
        # `status.privacyStatus`, `status.selfDeclaredMadeForKids`, `status.
        # containsSyntheticMedia`, `snippet.defaultLanguage`, or `recordingDetails.
        # recordingDate` preserves the existing value, except that updating `status` on
        # forced-private or members-only videos requires sending the current `status.
        # privacyStatus` value to avoid a `403 forbiddenPrivacySetting` error. For
        # method-specific error responses, see [videos.update errors](https://developers.
        # google.com/youtube/data/reference/rest/v3/errors#videos_youtube.videos.update).
        # For code examples, see [videos.update code snippets](https://developers.
        # google.com/youtube/data/code_samples/code_snippets?method=videos.update).
        # @param [Array<String>, String] part
        #   Required. Serves two purposes in this operation: it identifies the properties
        #   that the write operation sets as well as the properties that the API response
        #   includes. Valid values are `brandPartner`, `contentDetails`, `fileDetails`, `
        #   id`, `liveStreamingDetails`, `localizations`, `paidProductPlacementDetails`, `
        #   player`, `processingDetails`, `recordingDetails`, `snippet`, `statistics`, `
        #   status`, `suggestions`, and `topicDetails`. When updating a writable part,
        #   omitted properties are cleared or reset to their defaults except for the
        #   preserved fields listed in the method description (including the `status.
        #   privacyStatus` requirement for forced-private and members-only videos). Parts
        #   that don't contain writable values (such as `statistics`) are still included
        #   in the API response when specified.
        # @param [Google::Apis::YoutubeV3::Video] video_object
        # @param [String] on_behalf_of_content_owner
        #   Indicates that the request's authorization credentials identify a YouTube CMS
        #   user who is acting on behalf of the content owner specified in the parameter
        #   value. This parameter can only be used in a properly authorized request and is
        #   intended exclusively for YouTube content partners. It allows content owners
        #   that own and manage multiple YouTube channels to authenticate once and access
        #   their video and channel data without providing separate authentication
        #   credentials for each individual channel. The CMS account that the user
        #   authenticates with must be linked to the specified YouTube content owner.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::YoutubeV3::Video] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::YoutubeV3::Video]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def update_video(part, video_object = nil, on_behalf_of_content_owner: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:put, 'youtube/v3/videos', options)
          command.request_representation = Google::Apis::YoutubeV3::Video::Representation
          command.request_object = video_object
          command.response_representation = Google::Apis::YoutubeV3::Video::Representation
          command.response_class = Google::Apis::YoutubeV3::Video
          command.query['onBehalfOfContentOwner'] = on_behalf_of_content_owner unless on_behalf_of_content_owner.nil?
          command.query['part'] = part unless part.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Uploads a watermark image to YouTube and sets it for a channel. Every request
        # must include both an uploaded image and an `InvideoBranding` JSON request body
        # (`timing` is required), sent to the upload URI (`/upload/youtube/v3/watermarks/
        # set`). Requests sent to the metadata-only URI without image media fail.
        # Uploaded images must meet the following requirements: * **Aspect ratio:**
        # Square (1:1) * **Dimensions:** 150x150 pixels to 1920x1920 pixels * **Maximum
        # file size:** 1 MiB (uploads between 1 MiB and 10 MiB are rejected with HTTP
        # 400 `badRequest`; uploads over 10 MiB fail with HTTP 413 `uploadTooLarge`) * **
        # Accepted media MIME types:** `image/jpeg`, `image/png`, `application/octet-
        # stream` If successful, this method returns an HTTP `204 No Content` response
        # with an empty body. For method-specific error responses, see [watermarks.set
        # errors](https://developers.google.com/youtube/data/reference/rest/v3/errors#
        # watermarks_youtube.watermarks.set).
        # @param [String] channel_id
        #   Required. Specifies the YouTube channel ID for which the watermark is being
        #   provided. The authenticated user must have write permission on the specified
        #   channel.
        # @param [Google::Apis::YoutubeV3::InvideoBranding] invideo_branding_object
        # @param [String] on_behalf_of_content_owner
        #   Intended exclusively for YouTube content partners and valid only in an [
        #   authorized request](https://developers.google.com/youtube/data/guides/
        #   authentication). Indicates that the request's authorization credentials
        #   identify a YouTube CMS user acting on behalf of the specified content owner,
        #   allowing partners that manage multiple channels to authenticate once and
        #   manage linked channels without authenticating separately for each channel. The
        #   authenticating CMS account must be linked to the specified YouTube content
        #   owner.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [IO, String] upload_source
        #   IO stream or filename containing content to upload
        # @param [String] content_type
        #   Content type of the uploaded content.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [NilClass] No result returned for this method
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [void]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def set_watermark(channel_id, invideo_branding_object = nil, on_behalf_of_content_owner: nil, fields: nil, quota_user: nil, upload_source: nil, content_type: nil, options: nil, &block)
          if upload_source.nil?
            command = make_simple_command(:post, 'youtube/v3/watermarks/set', options)
          else
            command = make_upload_command(:post, 'youtube/v3/watermarks/set', options)
            command.upload_source = upload_source
            command.upload_content_type = content_type
          end
          command.request_representation = Google::Apis::YoutubeV3::InvideoBranding::Representation
          command.request_object = invideo_branding_object
          command.query['channelId'] = channel_id unless channel_id.nil?
          command.query['onBehalfOfContentOwner'] = on_behalf_of_content_owner unless on_behalf_of_content_owner.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Deletes a channel's API-configured watermark image. This method only removes a
        # watermark configured through the YouTube Data API; it does not remove a
        # watermark set in YouTube Studio. If successful, this method returns an HTTP `
        # 204 No Content` response with an empty body. Calling this method for a channel
        # without an API-configured watermark returns HTTP 404 `notFound`. For method-
        # specific error responses, see [watermarks.unset errors](https://developers.
        # google.com/youtube/data/reference/rest/v3/errors#watermarks_youtube.watermarks.
        # unset).
        # @param [String] channel_id
        #   Required. Specifies the YouTube channel ID for which the watermark is being
        #   removed. The authenticated user must have write permission on the specified
        #   channel.
        # @param [String] on_behalf_of_content_owner
        #   Intended exclusively for YouTube content partners and valid only in an [
        #   authorized request](https://developers.google.com/youtube/data/guides/
        #   authentication). Indicates that the request's authorization credentials
        #   identify a YouTube CMS user acting on behalf of the specified content owner,
        #   allowing partners that manage multiple channels to authenticate once and
        #   manage linked channels without authenticating separately for each channel. The
        #   authenticating CMS account must be linked to the specified YouTube content
        #   owner.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [NilClass] No result returned for this method
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [void]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def unset_watermark(channel_id, on_behalf_of_content_owner: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:post, 'youtube/v3/watermarks/unset', options)
          command.query['channelId'] = channel_id unless channel_id.nil?
          command.query['onBehalfOfContentOwner'] = on_behalf_of_content_owner unless on_behalf_of_content_owner.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Establishes a server-streaming connection to receive live chat messages for a
        # specific chat with low latency. When you connect, the API sends recent chat
        # history and continues pushing new messages over the open connection, ordered
        # from oldest to newest within each response. Each stream is short-lived and
        # closes from the server side after about 10 seconds (with a 30-second RPC
        # deadline). Each response includes a `nextPageToken`; call `liveChatMessages.
        # streamList` in a loop, passing the latest `nextPageToken` as `pageToken`
        # whenever the server ends the stream or your client disconnects. For a Python
        # gRPC streaming example, see the [Streaming Live Chat](https://developers.
        # google.com/youtube/data/live/streaming-live-chat) guide. Public live chats can
        # be read with an API key or OAuth 2.0 authorization. Private, members-only, or
        # paygated live chats, and viewing active poll tallies as the channel owner or a
        # voter, require OAuth 2.0 authorization. For method-specific HTTP REST and gRPC
        # error responses, see [liveChatMessages.streamList errors](https://developers.
        # google.com/youtube/data/reference/rest/v3/errors#liveChatMessages_youtube.
        # liveChatMessages.streamList).
        # @param [String] hl
        #   Specifies the localization language in which system messages, Super Sticker
        #   and gift text, and currency display strings are returned. For example, English
        #   (`en-US`, the default) formats currency as `$1.50`, whereas French (`fr`)
        #   formats it as `1,50 $`. The value must be a language code returned by [
        #   i18nLanguages.list](https://developers.google.com/youtube/data/reference/rest/
        #   v3/i18nLanguages/list).
        # @param [String] live_chat_id
        #   Required. The ID of the live chat for which messages should be returned. The
        #   live chat ID associated with a broadcast is returned in the [liveBroadcast](
        #   https://developers.google.com/youtube/data/reference/rest/v3/liveBroadcasts#
        #   LiveBroadcast) resource's `snippet.liveChatId` property or the [video](https://
        #   developers.google.com/youtube/data/reference/rest/v3/videos#Video.FIELDS.
        #   live_streaming_details) resource's `liveStreamingDetails.activeLiveChatId`
        #   property.
        # @param [Fixnum] max_results
        #   Specifies the maximum number of items returned in the result set. Acceptable
        #   values are `200` to `2000`, inclusive (enforced on `liveChatMessages.list`),
        #   and the default value is `500`. On `liveChatMessages.streamList`, this caps
        #   each streamed response batch. An initial request made without a `pageToken`
        #   returns only the most recent messages (up to 75 messages plus ticker and gift
        #   events, which can be fewer than `maxResults`) and doesn't retrieve older
        #   messages.
        # @param [String] page_token
        #   Identifies a specific page in the result set to retrieve. Pass the `
        #   nextPageToken` property from a previous response to fetch subsequent messages,
        #   or to reopen `liveChatMessages.streamList` in a loop after the server closes
        #   the stream or your client disconnects.
        # @param [Array<String>, String] part
        #   Required. Specifies a comma-separated list of `liveChatMessage` resource parts
        #   that the API response includes. Supported values are `id`, `snippet`, and `
        #   authorDetails`.
        # @param [Fixnum] profile_image_size
        #   Specifies the square dimensions, in pixels, of user profile images returned in
        #   `authorDetails.profileImageUrl`. Acceptable values are `16` to `720`,
        #   inclusive. The default value is `88` (88px by 88px); out-of-range values on `
        #   liveChatMessages.streamList` fall back to `88`.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::YoutubeV3::LiveChatMessageListResponse] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::YoutubeV3::LiveChatMessageListResponse]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def stream_youtube_v3_live_chat_message(hl: nil, live_chat_id: nil, max_results: nil, page_token: nil, part: nil, profile_image_size: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'youtube/v3/liveChat/messages/stream', options)
          command.response_representation = Google::Apis::YoutubeV3::LiveChatMessageListResponse::Representation
          command.response_class = Google::Apis::YoutubeV3::LiveChatMessageListResponse
          command.query['hl'] = hl unless hl.nil?
          command.query['liveChatId'] = live_chat_id unless live_chat_id.nil?
          command.query['maxResults'] = max_results unless max_results.nil?
          command.query['pageToken'] = page_token unless page_token.nil?
          command.query['part'] = part unless part.nil?
          command.query['profileImageSize'] = profile_image_size unless profile_image_size.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end

        protected

        def apply_command_defaults(command)
          command.query['key'] = key unless key.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
        end
      end
    end
  end
end
