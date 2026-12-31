class MarkdownRenderer
  ALLOWED_TAGS = %w[ p br h1 h2 h3 h4 h5 h6 ul ol li blockquote pre code a strong em del hr table thead tbody tr th td img ].freeze
  ALLOWED_ATTRIBUTES = %w[ href title src alt ].freeze

  def self.render(text)
    return "".html_safe if text.blank?

    html = Commonmarker.to_html(
      text.to_s,
      options: { extension: { table: true, strikethrough: true, autolink: true } }
    )

    ActionController::Base.helpers.sanitize(html, tags: ALLOWED_TAGS, attributes: ALLOWED_ATTRIBUTES).html_safe
  end
end
