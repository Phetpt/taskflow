# TaskFlow

> Turn ideas into action.

TaskFlow is a full-stack Kanban and project management
application designed to help individuals and teams organize
tasks, manage projects, and track progress efficiently.

## Project Status

Currently under development.

| Milestone | Description | Status |
|---|---|---|
| M00 | Project initialization | Completed |
| M01 | Database and infrastructure | Completed |
| M02 | Authentication and session management | Next |
| M03 | Workspace and team management | Planned |
| M04 | Boards and columns | Planned |
| M05 | Task management | Planned |
| M06 | Drag and drop and bulk operations | Planned |
| M07 | Quality assurance and refactoring | Planned |
| M08 | CI/CD and deployment | Planned |
| M09 | Documentation and release | Planned |

## Implemented Features

- React and Spring Boot project initialization
- PostgreSQL 17 with Docker Compose
- Persistent database storage using Docker volumes
- PostgreSQL health check
- Spring Boot database connectivity
- HikariCP connection pooling
- Flyway database migrations
- Users table with database constraints
- Environment-based database configuration

## Planned Features

- User registration and authentication
- Workspace and team management
- Kanban boards and customizable columns
- Task creation, editing, and assignment
- Drag-and-drop task management
- Task priorities and due dates
- Search and filtering
- Labels and checklists
- Activity history

## Technology Stack

### Frontend

- React
- TypeScript
- Vite
- ESLint

Planned additions:

- React Router
- TanStack Query
- Tailwind CSS
- shadcn/ui
- dnd-kit

### Backend

- Java 25 LTS
- Spring Boot 4.2
- Spring Web MVC
- Spring Data JPA
- Hibernate
- Jakarta Validation
- HikariCP
- Maven

### Database and Infrastructure

- PostgreSQL 17
- Flyway
- Docker
- Docker Compose

## Architecture

The backend will be organized by business feature,
including authentication, workspace management,
boards, and task management.

Database schema changes are managed through Flyway.
Hibernate validates the database schema at startup.

## Repository Structure

```text
taskflow/
├── frontend/          React application
├── backend/
│   ├── src/           Spring Boot source code
│   ├── compose.yaml   PostgreSQL configuration
│   ├── .env.example   Environment template
│   └── pom.xml        Maven configuration
└── README.md
```

## Getting Started

### Prerequisites

- Git
- Node.js 24
- npm
- Java 25
- Docker Engine
- Docker Compose
- DBeaver (optional)

### Frontend

```bash
cd frontend
npm ci
npm run dev
```

The development server normally runs at:

http://localhost:5173

### Backend

Run the following commands from the repository root.

#### 1. Configure environment variables

```bash
cd backend
cp .env.example .env
```

Set `POSTGRES_PASSWORD` in `.env` before starting
the database. Keep this file out of version control.

| Variable | Default |
|---|---|
| POSTGRES_DB | taskflow_db |
| POSTGRES_USER | taskflow_user |
| POSTGRES_PASSWORD | Required |
| POSTGRES_PORT | 55432 |

#### 2. Start PostgreSQL

```bash
docker compose up -d postgres
docker compose ps
```

Wait until the PostgreSQL container is healthy.

#### 3. Start the backend

For macOS or Linux using a trusted, shell-compatible
local `.env` file:

```bash
set -a
source .env
set +a

./mvnw spring-boot:run
```

The backend listens on http://localhost:8080.

Flyway applies pending database migrations during
application startup. Hibernate validates the schema.

Business API endpoints are planned for later milestones.

#### 4. Stop the database

Stop Spring Boot before shutting down PostgreSQL.

```bash
docker compose down
```

Database files are stored in a named Docker volume
and persist across container recreation.

## Database Migrations

Migration files are located in:

`backend/src/main/resources/db/migration/`

| Version | Description |
|---|---|
| V1 | Create users table |

Create a new versioned migration for future schema
changes. Keep previously applied migrations unchanged.

## Verification

The following checks have been performed locally:

- PostgreSQL container health
- Spring Boot startup
- Database connectivity
- Flyway migration execution and validation
- Primary key and unique constraints
- Check and not-null constraints
- Transaction rollback
- Database persistence across container recreation