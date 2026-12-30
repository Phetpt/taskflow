# TaskFlow

> Turn ideas into action.

TaskFlow is a full-stack Kanban and project management
application designed to help individuals and teams organize
tasks, manage projects, and track progress efficiently.

## Project Status

Currently under development.

The React frontend and Spring Boot backend have been
initialized in a single Git repository.

## Planned Features

- User registration and authentication
- Workspace and team management
- Kanban boards and customizable columns
- Task creation, editing, and assignment
- Drag-and-drop task management
- Task priorities and due dates
- Automated testing and CI/CD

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
- Jakarta Validation
- Maven

### Database

- PostgreSQL
- Flyway

### Planned Infrastructure

- Docker
- Docker Compose
- GitHub Actions
- Testcontainers

## Architecture

The backend will be organized by business feature,
including authentication, workspace management,
boards, and task management.

## Repository Structure

```text
taskflow/
├── frontend/       React application
├── backend/        Spring Boot application
├── docs/           Project documentation
└── .github/        GitHub configuration
```

## Getting Started

### Prerequisites

- Git
- Node.js 24
- npm
- Java 25

### Frontend

```bash
cd frontend
npm ci
npm run dev
```

The development server normally runs at:

http://localhost:5173

### Backend

```bash
cd backend
./mvnw --version
./mvnw compile
```

Database configuration and backend startup
instructions will be added in the next milestone.
