module ApplicationHelper
  # Returns the uploaded attachment when present, otherwise the external URL string.
  def record_image_source(record, attachment, url_field)
    if record.public_send(attachment).attached?
      record.public_send(attachment)
    elsif record.public_send(url_field).present?
      record.public_send(url_field)
    end
  end
end
