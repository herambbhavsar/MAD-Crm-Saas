# Testing Guide - Water Purifier Distributor SaaS

## Quick Start

1. **Start the development server:**
   ```bash
   npm run dev
   ```

2. **Open your browser:**
   - Navigate to: `http://localhost:3000`

## Testing Workflow

### Step 1: Create Test Users

#### Create Admin User
1. Register at `/api/auth/register` (or create via API)
   ```json
   {
     "email": "admin@test.com",
     "password": "admin123",
     "name": "Admin User",
     "role": "admin"
   }
   ```

#### Create Lead Manager
```json
{
  "email": "leadmanager@test.com",
  "password": "manager123",
  "name": "Lead Manager",
  "role": "lead_manager"
}
```

#### Create Salesperson
```json
{
  "email": "salesperson@test.com",
  "password": "sales123",
  "name": "Sales Person",
  "role": "salesperson"
}
```

#### Create Client
```json
{
  "email": "client@test.com",
  "password": "client123",
  "name": "Test Client",
  "role": "client"
}
```

### Step 2: Test Authentication

1. **Login:**
   - Visit any dashboard page
   - Should redirect to home if not logged in
   - Use `/api/auth/login` endpoint:
     ```json
     {
       "email": "admin@test.com",
       "password": "admin123"
     }
     ```

2. **Test Session:**
   - Check `/api/auth/me` to verify current user
   - Should return user details if authenticated

### Step 3: Test Lead Management (Lead Manager)

1. **Login as Lead Manager:**
   - Email: `leadmanager@test.com`
   - Password: `manager123`

2. **Create a Lead:**
   - Navigate to: `/leads/new`
   - Fill in the form:
     - Name: "John Doe"
     - Phone: "1234567890"
     - Email: "john@example.com"
     - Source: "Website"
     - Lead Quality: "High"
   - Submit and verify redirect to success page

3. **Verify Lead Created:**
   - Check database or use API: `GET /api/leads`

### Step 4: Test Admin Dashboard

1. **Login as Admin:**
   - Email: `admin@test.com`
   - Password: `admin123`

2. **View Leads:**
   - Navigate to: `/admin/dashboard`
   - Should see all leads in table

3. **Assign Salesperson:**
   - Use dropdown in leads table
   - Select a salesperson
   - Verify assignment updates

4. **View Lead Details:**
   - Click "View Details" on any lead
   - Verify modal shows all lead information

### Step 5: Test Salesperson Dashboard

1. **Login as Salesperson:**
   - Email: `salesperson@test.com`
   - Password: `sales123`

2. **View Assigned Leads:**
   - Navigate to: `/salesperson/dashboard`
   - Should only see leads assigned to this salesperson

3. **Update Lead Stage:**
   - Select a lead
   - Change stage using dropdown
   - Verify stage updates

4. **Create Order (Payment Stage):**
   - Move lead to "Approval" stage
   - Enter order amount (e.g., 50000)
   - Move to "Payment" stage
   - Verify:
     - Order is created automatically
     - Lead moves to "Completed" stage
     - Order status is "completed"

### Step 6: Test AMC Management (Admin)

1. **Login as Admin**

2. **Navigate to AMC Management:**
   - Go to: `/admin/amc`
   - Or click link from admin dashboard

3. **Create AMC:**
   - Find a completed order
   - Click "Create AMC"
   - Set:
     - Start Date: Today
     - Next Due Date: 1 year from today
     - Enable Reminder: Yes
   - Save and verify

4. **View Upcoming AMCs:**
   - Check "Upcoming AMC Due Dates" section
   - Should show AMCs due in next 30 days

5. **Edit AMC:**
   - Click "Edit AMC" on any existing AMC
   - Update dates
   - Verify changes save

### Step 7: Test Client Dashboard

1. **Create Order with Client Link:**
   - As salesperson, create order for lead with email matching client
   - Order should auto-link to client

2. **Login as Client:**
   - Email: `client@test.com`
   - Password: `client123`

3. **View Orders:**
   - Navigate to: `/client/dashboard`
   - Should see orders linked to this client

4. **View AMC:**
   - If AMC exists for order, should see:
     - Start date
     - Next due date
     - Reminder status
     - Overdue/due soon warnings

5. **Test Call Support:**
   - Click "Call Support" button
   - Should prompt for phone call

### Step 8: Test Reports (Admin)

1. **Login as Admin**

2. **Navigate to Reports:**
   - Go to: `/admin/reports`

3. **Monthly Sales Report:**
   - Select date range
   - View:
     - Total completed orders
     - Total revenue
     - Order details table

4. **Salesperson Efficiency Report:**
   - Switch to "Salesperson Efficiency" tab
   - Verify:
     - Assigned leads count
     - Completed orders count
     - Conversion rate calculation
     - Total revenue per salesperson

### Step 9: Test Input Validation

1. **Lead Form Validation:**
   - Try submitting with empty name → Should show error
   - Try invalid phone → Should show error
   - Try invalid email → Should show error

2. **AMC Form Validation:**
   - Try due date before start date → Should show error
   - Try empty dates → Should show error

3. **Report Date Validation:**
   - Try end date before start date → Should show error
   - Try date range > 365 days → Should show error

### Step 10: Test Security & Access Control

1. **Unauthorized Access:**
   - Try accessing `/admin/dashboard` without login → Should redirect
   - Try accessing `/salesperson/dashboard` as client → Should deny
   - Try accessing `/leads/new` as salesperson → Should deny

2. **Role-Based Data Access:**
   - Salesperson should only see assigned leads
   - Client should only see their own orders
   - Admin should see everything

## API Testing (Optional)

You can also test using API endpoints directly:

### Test Authentication Endpoints:
```bash
# Register
POST http://localhost:3000/api/auth/register
Content-Type: application/json

{
  "email": "test@example.com",
  "password": "test123",
  "name": "Test User"
}

# Login
POST http://localhost:3000/api/auth/login
Content-Type: application/json

{
  "email": "test@example.com",
  "password": "test123"
}

# Get Current User
GET http://localhost:3000/api/auth/me
```

### Test Lead Endpoints:
```bash
# Get Leads (requires auth)
GET http://localhost:3000/api/leads

# Create Lead (requires Lead Manager role)
POST http://localhost:3000/api/leads
Content-Type: application/json

{
  "name": "Test Lead",
  "phone": "1234567890",
  "email": "lead@test.com",
  "source": "website",
  "leadQuality": "high"
}
```

## Common Issues & Solutions

1. **Database Connection Error:**
   - Check `.env` file has correct `DATABASE_URL`
   - Verify MySQL server is running
   - Run `npm run db:push` to sync schema

2. **Authentication Not Working:**
   - Check `JWT_SECRET` is set in `.env`
   - Clear browser cookies and try again
   - Verify user exists in database

3. **Page Not Loading:**
   - Check dev server is running: `npm run dev`
   - Check browser console for errors
   - Verify all dependencies installed: `npm install`

4. **Data Not Showing:**
   - Check API responses in browser Network tab
   - Verify database has data
   - Check role permissions match expected access

## Test Checklist

- [ ] User registration works
- [ ] Login/logout works
- [ ] Lead Manager can create leads
- [ ] Admin can view all leads
- [ ] Admin can assign salespersons
- [ ] Salesperson can see only assigned leads
- [ ] Salesperson can update lead stages
- [ ] Order created automatically on payment stage
- [ ] Admin can create AMC for orders
- [ ] Client can view their orders
- [ ] Client can see AMC information
- [ ] Reports show correct data
- [ ] Input validation works
- [ ] Unauthorized access is blocked
- [ ] Mobile responsive design works

## Next Steps After Testing

1. Fix any bugs found
2. Add more test data for comprehensive testing
3. Test edge cases
4. Performance testing with large datasets
5. Security audit
6. Prepare for deployment

