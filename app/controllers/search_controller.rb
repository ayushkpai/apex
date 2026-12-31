class SearchController < PublicController
  def index
    @query = params[:q].to_s.strip
    @results = {}

    return if @query.blank?

    pattern = "%#{ActiveRecord::Base.sanitize_sql_like(@query.downcase)}%"

    @results = {
      "Cars" => Car.published.where("LOWER(name) LIKE ?", pattern).alphabetical.with_attached_image,
      "Circuits" => Circuit.published.where("LOWER(name) LIKE ?", pattern).alphabetical.includes(layouts: { map_attachment: :blob }),
      "Drivers" => Driver.published.where("LOWER(name) LIKE ?", pattern).alphabetical.with_attached_photo,
      "Teams" => Team.published.where("LOWER(name) LIKE ?", pattern).alphabetical.with_attached_image
    }
  end
end
