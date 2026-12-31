class Team < ApplicationRecord
  include Sluggable
  include Publishable
  include RemovableImage

  has_one_attached :image
  has_removable_image :image

  has_many :driver_teams, dependent: :destroy
  has_many :drivers, through: :driver_teams
  has_many :team_cars, dependent: :destroy
  has_many :cars, through: :team_cars

  validates :name, presence: true, length: { maximum: 160 }
  validates :image_url, format: { with: HTTP_URL_FORMAT, allow_blank: true, message: "must start with http:// or https://" }

  validate :publishable_content, if: :published?

  private
    def publishable_content
      errors.add(:story, "can't be blank before publishing") if story.blank?
    end
end
