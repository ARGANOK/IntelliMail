
# IntelliMail

An email intelligence and automation application.

## Technology Stack

- Backend: Java 25, Spring Boot, Gradle
- Frontend: Next.js, React, TypeScript, Tailwind CSS
- Database: PostgreSQL
- Local database: Docker
- Package manager: pnpm

## Prerequisites

- JDK 25
- Node.js
- pnpm 12.15.0
- Docker Desktop

## Start the Backend

Ensure PostgreSQL is running, then execute from the repository root:

```powershell
cd backend
.\gradlew.bat bootRun
```

The backend runs on port 8080 by default.

## Start the Frontend

From the repository root, run:

```powershell
pnpm.cmd run dev:web
```

Open http://localhost:3000.

## Build the Frontend

```powershell
pnpm.cmd run build:web
```

## Run Backend Tests

```powershell
cd backend
.\gradlew.bat clean test
```

## Security

- Never commit real API keys, passwords, or OAuth tokens.
- Keep local environment files private.
- Use `.env.example` for placeholders only.
- Use database migrations before production deployment.
