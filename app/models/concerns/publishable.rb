module Publishable
  extend ActiveSupport::Concern

  included do
    scope :published, -> { where(published: true) }
    scope :alphabetical, -> { order(Arel.sql("LOWER(name) ASC"), :id) }
  end
end
