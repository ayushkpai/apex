class Car < ApplicationRecord
  include Sluggable
  include Publishable
  include RemovableImage

  has_one_attached :image
  has_removable_image :image

  has_many :generations, -> { order(:position, :id) }, dependent: :destroy, inverse_of: :car
  accepts_nested_attributes_for :generations, allow_destroy: true, reject_if: :reject_generation?

  has_many :driver_cars, dependent: :destroy
  has_many :drivers, through: :driver_cars
  has_many :team_cars, dependent: :destroy
  has_many :teams, through: :team_cars

  validates :name, presence: true, length: { maximum: 160 }
  validates :image_url, format: { with: HTTP_URL_FORMAT, allow_blank: true, message: "must start with http:// or https://" }

  validate :publishable_content, if: :published?

  private
    def reject_generation?(attributes)
      attributes["id"].blank? && %w[ label text image_url image ].all? { |key| attributes[key].blank? }
    end

    def publishable_content
      errors.add(:base, "A car needs an image (upload or URL) before it can be published") unless image.attached? || image_url.present?
      errors.add(:story, "can't be blank before publishing") if story.blank?
    end
end
