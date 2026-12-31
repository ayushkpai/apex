class Generation < ApplicationRecord
  include RemovableImage

  belongs_to :car

  has_one_attached :image
  has_removable_image :image

  validates :label, presence: true, length: { maximum: 120 }
  validates :image_url, format: { with: HTTP_URL_FORMAT, allow_blank: true, message: "must start with http:// or https://" }
end
