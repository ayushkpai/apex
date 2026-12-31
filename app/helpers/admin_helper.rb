module AdminHelper
  LABEL_CLASS = "block text-xs font-bold uppercase tracking-widest text-neutral-400"
  INPUT_CLASS = "mt-2 block w-full rounded-lg border border-neutral-700 bg-neutral-900 px-3 py-2 text-sm text-white placeholder-neutral-600 focus:border-violet-400 focus:outline-none"
  SECONDARY_BUTTON = "inline-block cursor-pointer rounded-lg border border-neutral-700 px-4 py-2 text-xs font-bold uppercase tracking-widest text-neutral-200 transition hover:border-neutral-500 hover:text-white"
  DANGER_BUTTON = "cursor-pointer rounded-lg border border-neutral-700 px-3 py-1 text-xs font-bold uppercase tracking-widest text-neutral-300 transition hover:border-red-500 hover:text-red-300"
  ICON_BUTTON = "cursor-pointer rounded-lg border border-neutral-700 px-2.5 py-1 text-sm font-bold text-neutral-300 transition hover:border-neutral-500 hover:text-white"

  # Primary action button tinted to match the section being edited.
  def primary_button(accent = :general)
    classes = [ "inline-block cursor-pointer rounded-lg px-5 py-2.5 text-xs font-black uppercase tracking-widest transition" ]
    classes << accent_class(accent, :solid_bg)
    classes << accent_class(accent, :solid_hover)
    classes << accent_class(accent, :solid_text)
    classes.join(" ")
  end

  def admin_status_badge(published)
    if published
      tag.span "Published", class: "rounded-full border border-emerald-700 bg-emerald-950/60 px-2.5 py-0.5 text-[0.65rem] font-bold uppercase tracking-widest text-emerald-300"
    else
      tag.span "Draft", class: "rounded-full border border-neutral-700 bg-neutral-900 px-2.5 py-0.5 text-[0.65rem] font-bold uppercase tracking-widest text-neutral-400"
    end
  end
end
