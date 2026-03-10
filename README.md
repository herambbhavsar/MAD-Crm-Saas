# SaaS MVP - Next.js with MySQL

A full-stack SaaS MVP built with Next.js App Router, Prisma ORM, and MySQL database.

## Project Structure

```
/app          - Next.js App Router pages and routes
/app/api      - API routes
/lib          - Utility functions and shared code
/prisma       - Prisma schema and migrations
```

## Setup Instructions

### 1. Install Dependencies

```bash
npm install
```

### 2. Configure Environment Variables

Copy `.env.example` to `.env` and update with your database credentials:

```bash
cp .env.example .env
```

Update the `DATABASE_URL` in `.env`:
```
DATABASE_URL="mysql://username:password@host:port/database_name"
```

### 3. Setup Database

Generate Prisma Client:
```bash
npm run db:generate
```

Push schema to database (for development):
```bash
npm run db:push
```

Or create a migration (for production):
```bash
npm run db:migrate
```

### 4. Run Development Server

```bash
npm run dev
```

Visit `http://localhost:3000` to see the app.

## API Routes

### Health Check
- `GET /api/health` - Test database connectivity

## Database Management

- `npm run db:generate` - Generate Prisma Client
- `npm run db:push` - Push schema changes to database (dev)
- `npm run db:migrate` - Create and apply migrations (prod)
- `npm run db:studio` - Open Prisma Studio (database GUI)

## Hostinger Deployment

### Prerequisites
1. MySQL database created in Hostinger control panel
2. Database credentials (host, port, username, password, database name)

### Environment Variables for Hostinger
Set these in your Hostinger hosting control panel:
- `DATABASE_URL` - MySQL connection string
- `NODE_ENV` - Set to `production`
- `NEXT_PUBLIC_APP_URL` - Your production URL

### Build for Production
```bash
npm run build
```

The `build` folder will contain the production-ready application.

## Notes

- Prisma Client is automatically generated and cached
- Database connection is managed through the Prisma singleton pattern
- Environment variables are required for database connection
- The project is configured for Hostinger deployment

