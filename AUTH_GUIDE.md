# Authentication System Guide

## Overview

This authentication system provides secure email/password authentication with role-based access control (RBAC) for your water purifier distributor SaaS.

## Features

- ✅ Email + password authentication
- ✅ Secure password hashing (bcryptjs)
- ✅ JWT-based session management
- ✅ HTTP-only cookies for security
- ✅ Role-based access control (RBAC)
- ✅ Middleware for route protection

## Roles & Permissions

### Admin
- Full access to all resources
- Can create users with any role
- Can view and manage all leads, orders, and AMC records

### Salesperson
- Can only access leads assigned to them
- Can create orders for their assigned leads
- Can view and manage AMC for their orders
- Cannot create new leads

### Lead Manager
- Can create and manage all leads
- Can assign leads to salespersons
- Cannot create orders or AMC

### Client
- Can only view their own orders and AMC
- Cannot access leads or create orders

## API Endpoints

### Authentication

#### POST `/api/auth/register`
Register a new user.

**Request Body:**
```json
{
  "email": "user@example.com",
  "password": "password123",
  "name": "John Doe",
  "phone": "+1234567890",
  "role": "client" // optional, defaults to "client"
}
```

**Response:**
```json
{
  "user": {
    "id": "user-id",
    "email": "user@example.com",
    "name": "John Doe",
    "role": "client"
  }
}
```

#### POST `/api/auth/login`
Login with email and password.

**Request Body:**
```json
{
  "email": "user@example.com",
  "password": "password123"
}
```

**Response:**
```json
{
  "user": {
    "id": "user-id",
    "email": "user@example.com",
    "name": "John Doe",
    "role": "client"
  }
}
```

#### POST `/api/auth/logout`
Logout and clear session.

**Response:**
```json
{
  "message": "Logged out successfully"
}
```

#### GET `/api/auth/me`
Get current authenticated user.

**Response:**
```json
{
  "user": {
    "id": "user-id",
    "email": "user@example.com",
    "name": "John Doe",
    "role": "client"
  }
}
```

### Protected Routes

#### Leads
- `GET /api/leads` - Get leads (filtered by role)
- `POST /api/leads` - Create lead (Lead Manager & Admin only)

#### Orders
- `GET /api/orders` - Get orders (filtered by role)
- `POST /api/orders` - Create order (Salesperson & Admin only)

#### AMC
- `GET /api/amc` - Get AMC records (filtered by role)
- `POST /api/amc` - Create AMC (Salesperson & Admin only)

## Usage in Your Code

### Protecting API Routes

```typescript
import { requireRole, RoleAccess } from '@/lib/middleware'
import { NextRequest, NextResponse } from 'next/server'

export async function GET(request: NextRequest) {
  // Require authentication
  const authResult = await requireRole(request, RoleAccess.authenticated)
  
  if (authResult instanceof NextResponse) {
    return authResult // Returns 401 if not authenticated
  }

  const { user } = authResult
  // user.id, user.email, user.name, user.role available here
}
```

### Role-Based Access

```typescript
// Only allow admin and salesperson
const authResult = await requireRole(request, RoleAccess.salesperson)

// Only allow lead manager
const authResult = await requireRole(request, RoleAccess.leadManager)

// Only allow admin
const authResult = await requireRole(request, RoleAccess.admin)
```

### Get Current User in Server Components

```typescript
import { getSession } from '@/lib/session'

export default async function MyComponent() {
  const session = await getSession()
  
  if (!session) {
    // Not authenticated
    return <div>Please login</div>
  }

  return <div>Welcome, {session.name}!</div>
}
```

## Environment Variables

Add to your `.env` file:

```env
JWT_SECRET="your-strong-random-secret-key-min-32-characters"
```

**Important:** Generate a strong random secret for production:
```bash
# Generate a random secret (Node.js)
node -e "console.log(require('crypto').randomBytes(32).toString('hex'))"
```

## Security Features

1. **Password Hashing**: Uses bcryptjs with 12 rounds
2. **JWT Tokens**: Signed with HS256 algorithm
3. **HTTP-Only Cookies**: Prevents XSS attacks
4. **Secure Cookies**: Enabled in production
5. **Session Validation**: Verifies token and checks user exists
6. **Role-Based Access**: Enforced at middleware level

## Production Checklist

- [ ] Set strong `JWT_SECRET` in production environment
- [ ] Enable HTTPS (required for secure cookies)
- [ ] Set `NODE_ENV=production`
- [ ] Review and adjust session expiration (default: 7 days)
- [ ] Implement rate limiting for login endpoints
- [ ] Add email verification for new registrations
- [ ] Implement password reset functionality
- [ ] Add logging for authentication events

## Example: Creating a Protected Route

```typescript
// app/api/protected/route.ts
import { NextRequest, NextResponse } from 'next/server'
import { requireRole, RoleAccess, AuthContext } from '@/lib/middleware'

export async function GET(request: NextRequest) {
  const authResult = await requireRole(request, RoleAccess.authenticated)

  if (authResult instanceof NextResponse) {
    return authResult
  }

  const { user } = authResult as AuthContext

  return NextResponse.json({
    message: `Hello ${user.name}!`,
    role: user.role,
  })
}
```

