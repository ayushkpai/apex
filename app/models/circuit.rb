class Circuit < ApplicationRecord
  include Sluggable
  include Publishable

  has_many :layouts, -> { order(:position, :id) }, dependent: :destroy, inverse_of: :circuit
  accepts_nested_attributes_for :layouts, allow_destroy: true, reject_if: :reject_layout?

  validates :name, presence: true, length: { maximum: 160 }

  validate :publishable_content, if: :published?

  def primary_layout
    layouts.first
  end

  private
    def reject_layout?(attributes)
      attributes["id"].blank? && %w[ name map_url text map ].all? { |key| attributes[key].blank? }
    end

    def publishable_content
      errors.add(:story, "can't be blank before publishing") if story.blank?

      active_layouts = layouts.reject(&:marked_for_destruction?)

      if active_layouts.empty?
        errors.add(:base, "A circuit needs at least one layout before it can be published")
        return
      end

      active_layouts.each do |layout|
        next if layout.map.attached? || layout.map_url.present?

        errors.add(:base, "Layout “#{layout.name.presence || 'Untitled'}” needs a map before the circuit can be published")
      end
    end
end
