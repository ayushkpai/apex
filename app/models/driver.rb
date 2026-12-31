class Driver < ApplicationRecord
  include Sluggable
  include Publishable
  include RemovableImage

  has_one_attached :photo
  has_removable_image :photo

  has_many :driver_teams, dependent: :destroy
  has_many :teams, through: :driver_teams
  has_many :driver_cars, dependent: :destroy
  has_many :cars, through: :driver_cars

  validates :name, presence: true, length: { maximum: 160 }
  validates :nationality, length: { maximum: 80 }, allow_blank: true
  validates :photo_url, format: { with: HTTP_URL_FORMAT, allow_blank: true, message: "must start with http:// or https://" }

  validate :publishable_content, if: :published?

  private
    def publishable_content
      errors.add(:story, "can't be blank before publishing") if story.blank?
    end
end
