module ApplicationHelper
  # Returns the uploaded attachment when present, otherwise the external URL string.
  def record_image_source(record, attachment, url_field)
    if record.public_send(attachment).attached?
      record.public_send(attachment)
    elsif record.public_send(url_field).present?
      record.public_send(url_field)
    end
  end

  def public_path_for(record)
    case record
    when Car then car_path(record)
    when Circuit then circuit_path(record)
    when Driver then driver_path(record)
    when Team then team_path(record)
    end
  end

  def public_nav_class(section)
    base = "text-xs font-bold uppercase tracking-[0.2em] transition"
    if controller_name == section
      "#{base} text-white underline decoration-red-600 decoration-2 underline-offset-8"
    else
      "#{base} text-neutral-400 hover:text-white"
    end
  end
end
