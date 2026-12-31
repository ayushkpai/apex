import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["input", "preview"]
  static values = { url: String }

  connect() {
    this.timeout = null
  }

  disconnect() {
    clearTimeout(this.timeout)
  }

  update() {
    clearTimeout(this.timeout)
    this.timeout = setTimeout(() => this.render(), 250)
  }

  async render() {
    const token = document.querySelector("meta[name='csrf-token']")?.content

    try {
      const response = await fetch(this.urlValue, {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
          "X-CSRF-Token": token,
          Accept: "application/json"
        },
        body: JSON.stringify({ text: this.inputTarget.value })
      })

      if (!response.ok) return

      const data = await response.json()
      this.previewTarget.innerHTML = data.html
    } catch (error) {
      // Keep the last good preview if the network or server hiccups.
    }
  }
}
