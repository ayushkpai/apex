import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["container", "template"]

  add(event) {
    event.preventDefault()

    this.counter = (this.counter || 0) + 1
    const unique = `${Date.now()}${this.counter}`
    const html = this.templateTarget.innerHTML.replace(/NEW_RECORD/g, unique)

    this.containerTarget.insertAdjacentHTML("beforeend", html)
    this.renumber()
  }

  remove(event) {
    event.preventDefault()

    const row = this.rowFor(event)
    if (!row) return

    const idInput = row.querySelector("input[name*='[id]']")
    const destroyInput = row.querySelector("[data-nested-form-target='destroy']")

    if (idInput && idInput.value) {
      if (destroyInput) destroyInput.value = "1"
      row.classList.add("hidden")
    } else {
      row.remove()
    }

    this.renumber()
  }

  moveUp(event) {
    event.preventDefault()

    const row = this.rowFor(event)
    const rows = this.visibleRows
    const previous = rows[rows.indexOf(row) - 1]

    if (previous) {
      this.containerTarget.insertBefore(row, previous)
      this.renumber()
      row.scrollIntoView({ block: "nearest" })
    }
  }

  moveDown(event) {
    event.preventDefault()

    const row = this.rowFor(event)
    const rows = this.visibleRows
    const next = rows[rows.indexOf(row) + 1]

    if (next) {
      this.containerTarget.insertBefore(next, row)
      this.renumber()
    }
  }

  rowFor(event) {
    return event.target.closest("[data-nested-form-target='row']")
  }

  get visibleRows() {
    return Array.from(this.containerTarget.querySelectorAll("[data-nested-form-target='row']"))
      .filter((row) => !row.classList.contains("hidden"))
  }

  renumber() {
    this.visibleRows.forEach((row, index) => {
      const position = row.querySelector("[data-nested-form-target='position']")
      if (position) position.value = index
    })
  }
}
