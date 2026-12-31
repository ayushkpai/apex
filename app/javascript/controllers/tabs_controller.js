import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["tab", "panel"]

  connect() {
    const selected = this.tabTargets.findIndex((tab) => tab.getAttribute("aria-selected") === "true")
    this.show(selected === -1 ? 0 : selected)
  }

  select(event) {
    this.show(this.tabTargets.indexOf(event.currentTarget))
  }

  show(index) {
    this.tabTargets.forEach((tab, i) => {
      const active = i === index

      tab.setAttribute("aria-selected", active ? "true" : "false")
      tab.classList.toggle("bg-amber-400", active)
      tab.classList.toggle("border-amber-400", active)
      tab.classList.toggle("text-black", active)
      tab.classList.toggle("border-neutral-800", !active)
      tab.classList.toggle("text-neutral-400", !active)
      tab.classList.toggle("hover:text-amber-300", !active)
    })

    this.panelTargets.forEach((panel, i) => panel.classList.toggle("hidden", i !== index))
  }
}
