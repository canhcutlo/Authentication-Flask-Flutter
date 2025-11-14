# Flask Authentication Backend

## Setup

- Create and activate venv (already created at `backend/venv` per your terminal). If needed, create one:

```
python -m venv venv
.\nvenv\Scripts\Activate.ps1
```

- Install dependencies:
```
pip install -r requirements.txt
```

- Configure environment in `.env`:
```
DATABASE_URL=sqlite:///app.db
JWT_SECRET_KEY=secret
```

## Run
```
python app.py
```
Server listens on http://127.0.0.1:5000

## API test with curl
```
# Register
curl -X POST http://127.0.0.1:5000/auth/register -H "Content-Type: application/json" -d '{"email":"test@example.com","password":"123456"}'

# Login
curl -X POST http://127.0.0.1:5000/auth/login -H "Content-Type: application/json" -d '{"email":"test@example.com","password":"123456"}'

# Me
curl http://127.0.0.1:5000/auth/me -H "Authorization: Bearer <token>"

# Logout
curl -X POST http://127.0.0.1:5000/auth/logout -H "Authorization: Bearer <token>"
```

## Notes
- Token blocklist is in-memory; restart clears revocations. For production, use Redis or database table.
- Consider adding refresh tokens and rotating JWTs.