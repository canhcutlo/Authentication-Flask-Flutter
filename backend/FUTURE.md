# Future Extensions

## Validation Improvements
- Enforce email format using regex or email-validator package.
- Password strength rules (min length, mix of chars) before creating user.

## Security Enhancements
- Use refresh tokens & access token rotation.
- Persist token blocklist (Redis / DB table) instead of in-memory set.
- Rate-limit login attempts.

## Database Migration
- Switch to PostgreSQL: update `DATABASE_URL` to e.g. `postgresql+psycopg://user:pass@host/dbname` and install `psycopg2-binary`.
- Add migrations via Alembic/Flask-Migrate.

## Roles & Authorization
- Add `role` column to `User` (default 'user').
- Decorator to restrict endpoints to admin role.

## Frontend Improvements
- Global interceptor to attach Authorization header automatically.
- Display error messages & success toasts.
- Store token using secure storage only; add biometric unlock.

## Observability
- Add structured logging (loguru or stdlib) and request IDs.
- Integrate Sentry for error tracking.
