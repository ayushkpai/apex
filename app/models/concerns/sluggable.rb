module Sluggable
  extend ActiveSupport::Concern

  included do
    before_validation :assign_slug
    validates :slug, presence: true, uniqueness: true
  end

  def to_param
    slug
  end

  private
    def assign_slug
      return unless slug.blank? || will_save_change_to_name?

      base = name.to_s.parameterize.presence || "item"
      candidate = base
      suffix = 2

      while self.class.where.not(id: id).exists?(slug: candidate)
        candidate = "#{base}-#{suffix}"
        suffix += 1
      end

      self.slug = candidate
    end
end
