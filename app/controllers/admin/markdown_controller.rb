module Admin
  class MarkdownController < BaseController
    def preview
      render json: { html: MarkdownRenderer.render(params[:text].to_s) }
    end
  end
end
