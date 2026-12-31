const SHOW_EVENTS = ["turbo:before-visit", "turbo:submit-start"]
const HIDE_EVENTS = ["turbo:load", "turbo:submit-end", "turbo:frame-load", "turbo:fetch-request-error", "pageshow"]
const MIN_VISIBLE_MS = 250

let hideTimer = null
let shownAt = 0

function buildLoader() {
  const loader = document.createElement("div")
  loader.id = "page-loading"
  loader.className = "page-loader"
  loader.setAttribute("role", "status")
  loader.setAttribute("aria-live", "polite")
  loader.setAttribute("aria-hidden", "true")
  loader.innerHTML = `
    <div class="loader-content">
      <div class="loader-ring-wrap" aria-hidden="true">
        <div class="loader-glow"></div>
        <div class="loader-ring"></div>
      </div>
      <p class="loader-text">Loading…</p>
    </div>
  `
  document.body.appendChild(loader)
  return loader
}

function ensureLoader() {
  return document.getElementById("page-loading") || buildLoader()
}

function show() {
  if (!document.body) return

  clearTimeout(hideTimer)
  const loader = ensureLoader()

  if (!loader.classList.contains("is-active")) shownAt = Date.now()

  loader.classList.add("is-active")
  loader.setAttribute("aria-hidden", "false")
}

function hide({ immediate = false } = {}) {
  clearTimeout(hideTimer)

  const finish = () => {
    const loader = document.getElementById("page-loading")
    if (!loader) return

    loader.classList.remove("is-active")
    loader.setAttribute("aria-hidden", "true")
  }

  if (immediate) {
    finish()
    return
  }

  // Keep the loader visible briefly so quick Turbo visits still register.
  const delay = Math.max(0, MIN_VISIBLE_MS - (Date.now() - shownAt))
  hideTimer = setTimeout(finish, delay)
}

SHOW_EVENTS.forEach((name) => document.addEventListener(name, () => show()))
HIDE_EVENTS.forEach((name) => document.addEventListener(name, () => hide()))

document.addEventListener("turbo:before-cache", () => {
  clearTimeout(hideTimer)
  hide({ immediate: true })
})

document.addEventListener("turbo:load", () => {
  ensureLoader()
  hide()
})

function initializePageLoader() {
  ensureLoader()
  show()

  if (document.readyState === "complete") {
    hide()
  } else {
    window.addEventListener("load", () => hide(), { once: true })
  }
}

if (document.readyState === "loading") {
  document.addEventListener("DOMContentLoaded", initializePageLoader)
} else {
  initializePageLoader()
}
