# TrainSync

Minimal multi-tenant training/compliance tracker. Built in a focused one-day session to practice Rails/Vue root-cause debugging workflows for technical interview prep.

## Tech Stack

- **Backend**: Rails 8 (API-only), Ruby 3.2, PostgreSQL 12
- **Frontend**: Vue 3 (Options API), Vite, Axios
- **Dev tools**: Bullet gem (N+1 detection), Vue DevTools

## Project Structure

```
/                   # Rails API app (root)
/frontend/          # Vue 3 SPA
```

## Setup

### Backend (Rails)
```bash
bundle install
rails db:create
rails db:migrate
rails db:seed
rails server        # http://localhost:3000
```

### Frontend (Vue)
```bash
cd frontend
npm install
npm run dev         # http://localhost:5173
```

## Models

- **Organization** — tenant (has_many users, compliance_items)
- **User** — belongs_to organization (has_many training_records)
- **TrainingRecord** — belongs_to user (title, status, completed_at)
- **ComplianceItem** — belongs_to organization (title, required, completed)

## API Routes

All routes under `/api/v1/`:
- `GET /organizations`
- `GET /users?org_id=`
- `GET /training_records?org_id=`
- `GET/PATCH /compliance_items/:id`

## Conventions

- Commit messages: imperative mood, prefix with Fix/Add/Bug as appropriate
- Bug commits use "Fixes #N" to close GitHub Issues
- No Co-Authored-By lines in commits

## Seeded Bugs (for debugging practice)

1. **N+1 query** on training records endpoint
2. **Multi-tenant data leak** — cross-org record access
3. **Vue reactivity issues** — stale state, deep mutation, race condition
