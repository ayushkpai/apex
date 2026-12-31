class PublicController < ApplicationController
  allow_unauthenticated_access

  layout "application"

  private
    # Published pages are public; drafts are visible only to a signed-in Admin for preview.
    def find_visible(model, slug)
      record = model.find_by!(slug: slug)
      raise ActiveRecord::RecordNotFound unless record.published? || authenticated?

      record
    end
end
