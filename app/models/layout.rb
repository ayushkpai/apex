class Layout < ApplicationRecord
  include RemovableImage

  belongs_to :circuit

  has_one_attached :map
  has_removable_image :map

  validates :name, presence: true, length: { maximum: 120 }
  validates :map_url, format: { with: HTTP_URL_FORMAT, allow_blank: true, message: "must start with http:// or https://" }
end
