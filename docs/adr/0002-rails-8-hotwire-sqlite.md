# Rails 8 + Hotwire + SQLite

Apex is a single Rails 8 application using Hotwire (Turbo + Stimulus), ERB, Tailwind CSS, SQLite, the built-in authentication generator, Active Storage for images, and a sanitised Markdown renderer for stories. We chose this over the initial Next.js + Postgres recommendation because Apex is server-rendered editorial pages with one Admin, so one deployable codebase with Rails' default SQLite database avoids running separate database and frontend services.

## Considered options

- **Next.js + Postgres + custom admin** — the original recommendation; two services and more code for a content site with one writer.
- **Static site + headless CMS** — less custom code, but a generic editing experience and an external dependency.
- **Rails API + React** — more moving parts with no gain for server-rendered pages.

## Consequences

- Development runs locally with no external services; SQLite and uploads live on local disk.
- Deploying later to AWS means one server with persistent storage and object storage for images (e.g. S3); moving to Postgres is possible but not expected.
