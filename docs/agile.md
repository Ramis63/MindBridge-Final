# Agile working agreement

This project is developed with Scrum sprints and a Kanban board (GitHub Projects).

- **Sprint length:** one week. Sprint planning on the first day, review and retrospective on the last day.
- **Backlog:** every item is a GitHub issue (user story or bug template) with story points and a priority label.
- **Board columns (Kanban):** Backlog, Sprint backlog, In progress, In review, Done. Work in progress is limited to two items.
- **Branches and pull requests:** each issue gets its own branch. A pull request is merged into `main` only when the pipeline is green (see `.github/workflows/ci.yml`).
- **Definition of done:** the checklist in `.github/PULL_REQUEST_TEMPLATE.md`.
- **Continuous delivery:** every merge to `main` runs the pipeline, is deployed to staging automatically, and reaches production after manual approval.
