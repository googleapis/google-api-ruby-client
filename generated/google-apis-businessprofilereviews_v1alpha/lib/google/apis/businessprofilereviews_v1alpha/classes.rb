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

require 'date'
require 'google/apis/core/base_service'
require 'google/apis/core/json_representation'
require 'google/apis/core/hashable'
require 'google/apis/errors'

module Google
  module Apis
    module BusinessprofilereviewsV1alpha
      
      # A generic empty message that you can re-use to avoid defining duplicated empty
      # messages in your APIs. A typical example is to use it as the request or the
      # response type of an API method. For instance: service Foo ` rpc Bar(google.
      # protobuf.Empty) returns (google.protobuf.Empty); `
      class Empty
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Response message for Reviews.ListReviews.
      class ListReviewsResponse
        include Google::Apis::Core::Hashable
      
        # If the number of reviews exceeded the requested page size, this field is
        # populated with a token to fetch the next page of reviews on a subsequent call
        # to ListReviews. If there are no more reviews, this field is not present in the
        # response.
        # Corresponds to the JSON property `nextPageToken`
        # @return [String]
        attr_accessor :next_page_token
      
        # The reviews.
        # Corresponds to the JSON property `reviews`
        # @return [Array<Google::Apis::BusinessprofilereviewsV1alpha::Review>]
        attr_accessor :reviews
      
        # The total number of reviews for this location.
        # Corresponds to the JSON property `totalSize`
        # @return [Fixnum]
        attr_accessor :total_size
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
          @reviews = args[:reviews] if args.key?(:reviews)
          @total_size = args[:total_size] if args.key?(:total_size)
        end
      end
      
      # Represents a review for a listing.
      class Review
        include Google::Apis::Core::Hashable
      
        # Output only. The body of the review as plain text with markups (in the
        # original language of the review).
        # Corresponds to the JSON property `comment`
        # @return [String]
        attr_accessor :comment
      
        # Output only. The timestamp for when the review was written.
        # Corresponds to the JSON property `createTime`
        # @return [String]
        attr_accessor :create_time
      
        # Identifier. The resource name. `locations/`location`/reviews/`review`` The
        # unique name for the review locations/*/reviews/*
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Output only. The encrypted unique identifier.
        # Corresponds to the JSON property `reviewId`
        # @return [String]
        attr_accessor :review_id
      
        # Output only. The media items associated with the review.
        # Corresponds to the JSON property `reviewMediaItems`
        # @return [Array<Google::Apis::BusinessprofilereviewsV1alpha::ReviewMediaItem>]
        attr_accessor :review_media_items
      
        # Represents the location owner/manager's reply to a review.
        # Corresponds to the JSON property `reviewReply`
        # @return [Google::Apis::BusinessprofilereviewsV1alpha::ReviewReply]
        attr_accessor :review_reply
      
        # Output only. URL for replying to the review.
        # Corresponds to the JSON property `reviewReplyUrl`
        # @return [String]
        attr_accessor :review_reply_url
      
        # Represents the author of the review.
        # Corresponds to the JSON property `reviewer`
        # @return [Google::Apis::BusinessprofilereviewsV1alpha::Reviewer]
        attr_accessor :reviewer
      
        # Output only. The star rating of the review.
        # Corresponds to the JSON property `starRating`
        # @return [Fixnum]
        attr_accessor :star_rating
      
        # Output only. The timestamp for when the review was last modified.
        # Corresponds to the JSON property `updateTime`
        # @return [String]
        attr_accessor :update_time
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @comment = args[:comment] if args.key?(:comment)
          @create_time = args[:create_time] if args.key?(:create_time)
          @name = args[:name] if args.key?(:name)
          @review_id = args[:review_id] if args.key?(:review_id)
          @review_media_items = args[:review_media_items] if args.key?(:review_media_items)
          @review_reply = args[:review_reply] if args.key?(:review_reply)
          @review_reply_url = args[:review_reply_url] if args.key?(:review_reply_url)
          @reviewer = args[:reviewer] if args.key?(:reviewer)
          @star_rating = args[:star_rating] if args.key?(:star_rating)
          @update_time = args[:update_time] if args.key?(:update_time)
        end
      end
      
      # Represents a media item (photo or video) associated with a review.
      class ReviewMediaItem
        include Google::Apis::Core::Hashable
      
        # Output only. Author-provided label for the `thumbnail_url`.
        # Corresponds to the JSON property `thumbnailLabel`
        # @return [String]
        attr_accessor :thumbnail_label
      
        # Output only. FIFE url for the photo, or video thumbnail if `video_url` is
        # present.
        # Corresponds to the JSON property `thumbnailUrl`
        # @return [String]
        attr_accessor :thumbnail_url
      
        # Output only. Playable video url.
        # Corresponds to the JSON property `videoUrl`
        # @return [String]
        attr_accessor :video_url
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @thumbnail_label = args[:thumbnail_label] if args.key?(:thumbnail_label)
          @thumbnail_url = args[:thumbnail_url] if args.key?(:thumbnail_url)
          @video_url = args[:video_url] if args.key?(:video_url)
        end
      end
      
      # Represents the location owner/manager's reply to a review.
      class ReviewReply
        include Google::Apis::Core::Hashable
      
        # Required. The body of the reply as plain text with markups in its original
        # language.
        # Corresponds to the JSON property `comment`
        # @return [String]
        attr_accessor :comment
      
        # Identifier. The resource name of the review reply. Format: locations/`location`
        # /reviews/`review`/reply
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Output only. The policy violation that resulted in rejection. Only populated
        # if review_reply_state is REJECTED.
        # Corresponds to the JSON property `policyViolation`
        # @return [String]
        attr_accessor :policy_violation
      
        # Output only. The state of the review reply.
        # Corresponds to the JSON property `reviewReplyState`
        # @return [String]
        attr_accessor :review_reply_state
      
        # Output only. The timestamp for when the reply was last modified.
        # Corresponds to the JSON property `updateTime`
        # @return [String]
        attr_accessor :update_time
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @comment = args[:comment] if args.key?(:comment)
          @name = args[:name] if args.key?(:name)
          @policy_violation = args[:policy_violation] if args.key?(:policy_violation)
          @review_reply_state = args[:review_reply_state] if args.key?(:review_reply_state)
          @update_time = args[:update_time] if args.key?(:update_time)
        end
      end
      
      # Represents the review summary for a location.
      class ReviewSummary
        include Google::Apis::Core::Hashable
      
        # Output only. The average star rating of all reviews for this location on a
        # scale of 1.0 to 5.0, where 5.0 is the highest rating. The value is precise up
        # to one decimal place (e.g. 4.2).
        # Corresponds to the JSON property `averageRating`
        # @return [Float]
        attr_accessor :average_rating
      
        # Identifier. The resource name of the review summary. Format: locations/`
        # location`/reviewSummary
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Output only. The total number of reviews for this location.
        # Corresponds to the JSON property `reviewCount`
        # @return [Fixnum]
        attr_accessor :review_count
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @average_rating = args[:average_rating] if args.key?(:average_rating)
          @name = args[:name] if args.key?(:name)
          @review_count = args[:review_count] if args.key?(:review_count)
        end
      end
      
      # Represents the author of the review.
      class Reviewer
        include Google::Apis::Core::Hashable
      
        # Output only. The name of the reviewer.
        # Corresponds to the JSON property `displayName`
        # @return [String]
        attr_accessor :display_name
      
        # Output only. The profile photo link of the reviewer.
        # Corresponds to the JSON property `profilePhotoUri`
        # @return [String]
        attr_accessor :profile_photo_uri
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @display_name = args[:display_name] if args.key?(:display_name)
          @profile_photo_uri = args[:profile_photo_uri] if args.key?(:profile_photo_uri)
        end
      end
      
      # Response for the search reviews request.
      class SearchReviewsResponse
        include Google::Apis::Core::Hashable
      
        # If the number of reviews exceeded the requested page size, this field is
        # populated with a token to fetch the next page of reviews on a subsequent calls.
        # If there are no more reviews, this field will not be present in the response.
        # Corresponds to the JSON property `nextPageToken`
        # @return [String]
        attr_accessor :next_page_token
      
        # Reviews with location information.
        # Corresponds to the JSON property `reviews`
        # @return [Array<Google::Apis::BusinessprofilereviewsV1alpha::Review>]
        attr_accessor :reviews
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
          @reviews = args[:reviews] if args.key?(:reviews)
        end
      end
    end
  end
end
