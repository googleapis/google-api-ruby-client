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
      
      class Empty
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListReviewsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class Review
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ReviewMediaItem
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ReviewReply
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ReviewSummary
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class Reviewer
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class SearchReviewsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class Empty
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
        end
      end
      
      class ListReviewsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :next_page_token, as: 'nextPageToken'
          collection :reviews, as: 'reviews', class: Google::Apis::BusinessprofilereviewsV1alpha::Review, decorator: Google::Apis::BusinessprofilereviewsV1alpha::Review::Representation
      
          property :total_size, as: 'totalSize'
        end
      end
      
      class Review
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :comment, as: 'comment'
          property :create_time, as: 'createTime'
          property :name, as: 'name'
          property :review_id, as: 'reviewId'
          collection :review_media_items, as: 'reviewMediaItems', class: Google::Apis::BusinessprofilereviewsV1alpha::ReviewMediaItem, decorator: Google::Apis::BusinessprofilereviewsV1alpha::ReviewMediaItem::Representation
      
          property :review_reply, as: 'reviewReply', class: Google::Apis::BusinessprofilereviewsV1alpha::ReviewReply, decorator: Google::Apis::BusinessprofilereviewsV1alpha::ReviewReply::Representation
      
          property :review_reply_url, as: 'reviewReplyUrl'
          property :reviewer, as: 'reviewer', class: Google::Apis::BusinessprofilereviewsV1alpha::Reviewer, decorator: Google::Apis::BusinessprofilereviewsV1alpha::Reviewer::Representation
      
          property :star_rating, as: 'starRating'
          property :update_time, as: 'updateTime'
        end
      end
      
      class ReviewMediaItem
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :thumbnail_label, as: 'thumbnailLabel'
          property :thumbnail_url, as: 'thumbnailUrl'
          property :video_url, as: 'videoUrl'
        end
      end
      
      class ReviewReply
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :comment, as: 'comment'
          property :name, as: 'name'
          property :policy_violation, as: 'policyViolation'
          property :review_reply_state, as: 'reviewReplyState'
          property :update_time, as: 'updateTime'
        end
      end
      
      class ReviewSummary
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :average_rating, as: 'averageRating'
          property :name, as: 'name'
          property :review_count, as: 'reviewCount'
        end
      end
      
      class Reviewer
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :display_name, as: 'displayName'
          property :profile_photo_uri, as: 'profilePhotoUri'
        end
      end
      
      class SearchReviewsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :next_page_token, as: 'nextPageToken'
          collection :reviews, as: 'reviews', class: Google::Apis::BusinessprofilereviewsV1alpha::Review, decorator: Google::Apis::BusinessprofilereviewsV1alpha::Review::Representation
      
        end
      end
    end
  end
end
