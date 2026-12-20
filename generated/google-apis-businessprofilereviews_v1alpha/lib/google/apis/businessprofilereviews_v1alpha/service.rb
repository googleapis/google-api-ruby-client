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
    module BusinessprofilereviewsV1alpha
      # Business Profile Reviews API
      #
      # The Business Profile Reviews API provides access to the reviews of business
      #  locations on Google, their review summaries, and the owners' replies to
      #  reviews. Projects that have a quota of 0 after enabling the API need to
      #  request Business Profile API access at https://developers.google.com/my-
      #  business/content/prereqs#request-access.
      #
      # @example
      #    require 'google/apis/businessprofilereviews_v1alpha'
      #
      #    Businessprofilereviews = Google::Apis::BusinessprofilereviewsV1alpha # Alias the module
      #    service = Businessprofilereviews::BusinessProfileReviewsService.new
      #
      # @see https://developers.google.com/my-business/
      class BusinessProfileReviewsService < Google::Apis::Core::BaseService
        DEFAULT_ENDPOINT_TEMPLATE = "https://businessprofilereviews.$UNIVERSE_DOMAIN$/"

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
                client_name: 'google-apis-businessprofilereviews_v1alpha',
                client_version: Google::Apis::BusinessprofilereviewsV1alpha::GEM_VERSION)
          @batch_path = 'batch'
        end
        
        # Returns the review summary for the specified location. For a location that is
        # not verified, the summary has an average rating and a review count of 0.
        # @param [String] name
        #   Required. The name of the review summary to fetch. Format: locations/`location`
        #   /reviewSummary
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::BusinessprofilereviewsV1alpha::ReviewSummary] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::BusinessprofilereviewsV1alpha::ReviewSummary]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def get_location_review_summary(name, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'v1alpha/{+name}', options)
          command.response_representation = Google::Apis::BusinessprofilereviewsV1alpha::ReviewSummary::Representation
          command.response_class = Google::Apis::BusinessprofilereviewsV1alpha::ReviewSummary
          command.params['name'] = name unless name.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Returns paginated list of reviews for multiple locations across an account.
        # @param [String] account
        #   Required. The name of the account from which to retrieve a list of reviews
        #   across multiple locations.
        # @param [Array<String>, String] location_names
        #   Required. A collection of locations to fetch reviews for, specified by their
        #   names.
        # @param [String] order_by
        #   Optional. Specifies the field to sort reviews by. If unspecified, the order of
        #   reviews returned will default to `update_time desc`. Valid orders to sort by
        #   are `rating`, `rating desc` and `update_time desc`. `rating` will return
        #   reviews in ascending order. `update_time` (i.e. ascending order) is not
        #   supported.
        # @param [Fixnum] page_size
        #   Optional. How many reviews to fetch per page. The default value is 50.
        # @param [String] page_token
        #   Optional. If specified, it fetches the next page of reviews.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::BusinessprofilereviewsV1alpha::SearchReviewsResponse] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::BusinessprofilereviewsV1alpha::SearchReviewsResponse]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def search_location_reviews(account: nil, location_names: nil, order_by: nil, page_size: nil, page_token: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'v1alpha/locations:searchReviews', options)
          command.response_representation = Google::Apis::BusinessprofilereviewsV1alpha::SearchReviewsResponse::Representation
          command.response_class = Google::Apis::BusinessprofilereviewsV1alpha::SearchReviewsResponse
          command.query['account'] = account unless account.nil?
          command.query['locationNames'] = location_names unless location_names.nil?
          command.query['orderBy'] = order_by unless order_by.nil?
          command.query['pageSize'] = page_size unless page_size.nil?
          command.query['pageToken'] = page_token unless page_token.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Deletes the response to the specified review. This operation is only valid if
        # the specified location is verified. Returns `FAILED_PRECONDITION` if the
        # location is not verified.
        # @param [String] name
        #   Required. The name of the review reply to delete.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::BusinessprofilereviewsV1alpha::Empty] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::BusinessprofilereviewsV1alpha::Empty]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def delete_location_review_reply(name, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:delete, 'v1alpha/{+name}', options)
          command.response_representation = Google::Apis::BusinessprofilereviewsV1alpha::Empty::Representation
          command.response_class = Google::Apis::BusinessprofilereviewsV1alpha::Empty
          command.params['name'] = name unless name.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Returns the specified review. Returns `NOT_FOUND` if the review does not exist,
        # has been deleted, or belongs to a location that is not verified.
        # @param [String] name
        #   Required. The name of the review to fetch.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::BusinessprofilereviewsV1alpha::Review] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::BusinessprofilereviewsV1alpha::Review]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def get_location_review(name, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'v1alpha/{+name}', options)
          command.response_representation = Google::Apis::BusinessprofilereviewsV1alpha::Review::Representation
          command.response_class = Google::Apis::BusinessprofilereviewsV1alpha::Review
          command.params['name'] = name unless name.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Returns the paginated list of reviews for the specified location. For a
        # location that is not verified, the list is empty.
        # @param [String] parent
        #   Required. The name of the location to fetch reviews for.
        # @param [String] order_by
        #   Optional. Specifies the field to sort reviews by. If unspecified, the order of
        #   reviews returned will default to `update_time desc`. Valid orders to sort by
        #   are `rating`, `rating desc` and `update_time desc`.
        # @param [Fixnum] page_size
        #   Optional. How many reviews to fetch per page. The maximum `page_size` is 50.
        # @param [String] page_token
        #   Optional. If specified, it fetches the next page of reviews.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::BusinessprofilereviewsV1alpha::ListReviewsResponse] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::BusinessprofilereviewsV1alpha::ListReviewsResponse]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def list_location_reviews(parent, order_by: nil, page_size: nil, page_token: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'v1alpha/{+parent}/reviews', options)
          command.response_representation = Google::Apis::BusinessprofilereviewsV1alpha::ListReviewsResponse::Representation
          command.response_class = Google::Apis::BusinessprofilereviewsV1alpha::ListReviewsResponse
          command.params['parent'] = parent unless parent.nil?
          command.query['orderBy'] = order_by unless order_by.nil?
          command.query['pageSize'] = page_size unless page_size.nil?
          command.query['pageToken'] = page_token unless page_token.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Updates the reply to the specified review. A reply is created if one does not
        # exist. Returns `NOT_FOUND` if the location is not verified. The returned reply
        # does not include the moderation state (`review_reply_state`) or policy
        # violation; read the review with `GetReview`, `ListReviews`, or `SearchReviews`
        # to get them.
        # @param [String] name
        #   Identifier. The resource name of the review reply. Format: locations/`location`
        #   /reviews/`review`/reply
        # @param [Google::Apis::BusinessprofilereviewsV1alpha::ReviewReply] review_reply_object
        # @param [String] update_mask
        #   Optional. Update mask.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::BusinessprofilereviewsV1alpha::ReviewReply] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::BusinessprofilereviewsV1alpha::ReviewReply]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def update_location_review_reply(name, review_reply_object = nil, update_mask: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:patch, 'v1alpha/{+name}', options)
          command.request_representation = Google::Apis::BusinessprofilereviewsV1alpha::ReviewReply::Representation
          command.request_object = review_reply_object
          command.response_representation = Google::Apis::BusinessprofilereviewsV1alpha::ReviewReply::Representation
          command.response_class = Google::Apis::BusinessprofilereviewsV1alpha::ReviewReply
          command.params['name'] = name unless name.nil?
          command.query['updateMask'] = update_mask unless update_mask.nil?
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
