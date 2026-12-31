module ApplicationHelper
  ACCENTS = {
    cars: {
      text: "text-red-400",
      hover_text: "hover:text-red-300",
      hover_border: "hover:border-red-500",
      decoration: "decoration-red-500",
      placeholder: "to-red-950/60",
      placeholder_text: "text-red-500/40",
      top_border: "border-t-red-500",
      solid_bg: "bg-red-600",
      solid_hover: "hover:bg-red-500",
      solid_text: "text-white",
      muted: "text-red-500/30",
      badge: "border-red-800 bg-red-950/50 text-red-200"
    },
    circuits: {
      text: "text-amber-400",
      hover_text: "hover:text-amber-300",
      hover_border: "hover:border-amber-400",
      decoration: "decoration-amber-400",
      placeholder: "to-amber-950/50",
      placeholder_text: "text-amber-500/40",
      top_border: "border-t-amber-400",
      solid_bg: "bg-amber-400",
      solid_hover: "hover:bg-amber-300",
      solid_text: "text-black",
      muted: "text-amber-500/30",
      badge: "border-amber-800 bg-amber-950/50 text-amber-200"
    },
    drivers: {
      text: "text-sky-400",
      hover_text: "hover:text-sky-300",
      hover_border: "hover:border-sky-400",
      decoration: "decoration-sky-400",
      placeholder: "to-sky-950/50",
      placeholder_text: "text-sky-500/40",
      top_border: "border-t-sky-400",
      solid_bg: "bg-sky-500",
      solid_hover: "hover:bg-sky-400",
      solid_text: "text-white",
      muted: "text-sky-500/30",
      badge: "border-sky-800 bg-sky-950/50 text-sky-200"
    },
    teams: {
      text: "text-emerald-400",
      hover_text: "hover:text-emerald-300",
      hover_border: "hover:border-emerald-400",
      decoration: "decoration-emerald-400",
      placeholder: "to-emerald-950/50",
      placeholder_text: "text-emerald-500/40",
      top_border: "border-t-emerald-400",
      solid_bg: "bg-emerald-500",
      solid_hover: "hover:bg-emerald-400",
      solid_text: "text-white",
      muted: "text-emerald-500/30",
      badge: "border-emerald-800 bg-emerald-950/50 text-emerald-200"
    },
    general: {
      text: "text-violet-400",
      hover_text: "hover:text-violet-300",
      hover_border: "hover:border-violet-400",
      decoration: "decoration-violet-400",
      placeholder: "to-violet-950/50",
      placeholder_text: "text-violet-500/40",
      top_border: "border-t-violet-400",
      solid_bg: "bg-violet-600",
      solid_hover: "hover:bg-violet-500",
      solid_text: "text-white",
      muted: "text-violet-500/30",
      badge: "border-violet-800 bg-violet-950/50 text-violet-200"
    }
  }.freeze

  # Returns a complete Tailwind class for the given section accent token.
  def accent_class(kind, token)
    palette = ACCENTS.fetch(kind&.to_sym, ACCENTS[:general])
    palette.fetch(token)
  end

  def accent_for(record)
    case record
    when Car then :cars
    when Circuit then :circuits
    when Driver then :drivers
    when Team then :teams
    else :general
    end
  end

  def accent_for_label(label)
    { "Cars" => :cars, "Circuits" => :circuits, "Drivers" => :drivers, "Teams" => :teams }[label] || :general
  end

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
    kind = section.to_sym
    base = "text-xs font-bold uppercase tracking-[0.2em] transition"
    if controller_name == section
      "#{base} text-white underline decoration-2 underline-offset-8 #{accent_class(kind, :decoration)}"
    else
      "#{base} text-neutral-400 #{accent_class(kind, :hover_text)}"
    end
  end
end
