# API Documentation - Quick Start Guide

## 🚀 Getting Started

This guide will help you quickly get started with the WorkSuite API documentation interface and REST API improvements.

## 📋 Prerequisites

- WorkSuite application installed and running
- Admin access to the application
- Basic understanding of REST APIs

## 🎯 Accessing the API Documentation

### Step 1: Login
Login to your WorkSuite application with admin credentials.

### Step 2: Navigate to API Documentation
Go to: **Settings > API Documentation**

Or directly access:
```
https://your-domain.com/account/api-documentation
```

### Step 3: Explore Endpoints
- Browse endpoints by category in the left sidebar
- Click on any endpoint to see detailed information
- Use tabs to view different aspects (Overview, Parameters, Request, Response, Try It)

## 🧪 Testing an API Endpoint

### Method 1: Using the Documentation Interface

1. **Find your endpoint** in the sidebar
2. **Click to expand** the endpoint card
3. **Switch to "Try It" tab**
4. **Enter authentication token** (if required):
   ```
   Bearer your-token-here
   ```
5. **Modify request body** (if applicable)
6. **Click "Send Request"**
7. **View the response** in real-time

### Method 2: Using cURL

```bash
# Get authentication token
curl -X POST https://your-domain.com/api/v1/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "admin@example.com",
    "password": "your-password"
  }'

# Use the token for authenticated requests
curl -X GET https://your-domain.com/api/v1/dashboard \
  -H "Authorization: Bearer YOUR_TOKEN_HERE" \
  -H "Content-Type: application/json"
```

### Method 3: Using JavaScript

```javascript
// Login
const loginResponse = await fetch('https://your-domain.com/api/v1/auth/login', {
  method: 'POST',
  headers: {
    'Content-Type': 'application/json',
  },
  body: JSON.stringify({
    email: 'admin@example.com',
    password: 'your-password'
  })
});

const { data } = await loginResponse.json();
const token = data.token;

// Make authenticated request
const dashboardResponse = await fetch('https://your-domain.com/api/v1/dashboard', {
  headers: {
    'Authorization': `Bearer ${token}`,
    'Content-Type': 'application/json',
  }
});

const dashboardData = await dashboardResponse.json();
console.log(dashboardData);
```

## 🔑 Authentication Flow

### 1. Get Your Token

**Endpoint:** `POST /api/v1/auth/login`

**Request:**
```json
{
  "email": "user@example.com",
  "password": "your-password"
}
```

**Response:**
```json
{
  "status": "success",
  "message": "Logged in successfully",
  "data": {
    "token": "1|abc123...",
    "user": { ... },
    "expires": "2027-01-14T12:00:00+00:00",
    "expires_in": 525600
  }
}
```

### 2. Use the Token

Add to request headers:
```
Authorization: Bearer 1|abc123...
```

### 3. Refresh Token (Before Expiry)

**Endpoint:** `GET /api/v1/auth/refresh`

### 4. Logout

**Endpoint:** `POST /api/v1/auth/logout`

## 📊 Common API Operations

### Get Dashboard Data
```bash
GET /api/v1/dashboard
Authorization: Bearer YOUR_TOKEN
```

### List Projects
```bash
GET /api/v1/project
Authorization: Bearer YOUR_TOKEN
```

### Create a Task
```bash
POST /api/v1/task
Authorization: Bearer YOUR_TOKEN
Content-Type: application/json

{
  "heading": "New Task",
  "description": "Task description",
  "project_id": 1,
  "due_date": "2026-01-20",
  "priority": "high"
}
```

### Clock In Attendance
```bash
POST /api/v1/attendance/clock-in
Authorization: Bearer YOUR_TOKEN
Content-Type: application/json

{
  "latitude": "40.7128",
  "longitude": "-74.0060",
  "working_from": "office"
}
```

## 🛠️ For Developers

### Using the API Response Trait

Add to your controller:

```php
<?php

namespace App\Http\Controllers\API;

use Modules\RestAPI\Http\Controllers\ApiBaseController;
use Modules\RestAPI\Traits\ApiResponseTrait;

class MyController extends ApiBaseController
{
    use ApiResponseTrait;

    public function index()
    {
        $data = MyModel::all();
        return $this->successResponse($data, 'Data retrieved');
    }

    public function store(Request $request)
    {
        $validated = $request->validate([
            'name' => 'required|string',
            'email' => 'required|email',
        ]);

        $item = MyModel::create($validated);
        return $this->createdResponse($item);
    }

    public function show($id)
    {
        $item = MyModel::find($id);
        
        if (!$item) {
            return $this->notFoundResponse('Item not found');
        }

        return $this->successResponse($item);
    }

    public function destroy($id)
    {
        MyModel::findOrFail($id)->delete();
        return $this->deletedResponse();
    }
}
```

### Adding Rate Limiting

In your routes file:

```php
Route::middleware(['api.rate.limit:100,1'])->group(function () {
    // 100 requests per minute
    Route::get('/endpoint', [Controller::class, 'method']);
});
```

### Logging API Activity

```php
public function importantAction(Request $request)
{
    $this->logActivity('Important action performed', [
        'action' => 'data_export',
        'records' => 100
    ]);

    // Your logic here
}
```

## 📝 Response Format Examples

### Success Response
```json
{
  "status": "success",
  "message": "Operation completed",
  "data": { ... }
}
```

### Error Response
```json
{
  "status": "error",
  "message": "Error description",
  "errors": { ... }
}
```

### Validation Error
```json
{
  "status": "error",
  "message": "Validation failed",
  "errors": {
    "email": ["The email field is required."],
    "password": ["The password must be at least 8 characters."]
  }
}
```

### Paginated Response
```json
{
  "status": "success",
  "message": "Data retrieved",
  "data": [...],
  "pagination": {
    "total": 100,
    "per_page": 15,
    "current_page": 1,
    "last_page": 7,
    "from": 1,
    "to": 15,
    "has_more_pages": true
  }
}
```

## ⚡ Quick Tips

### 1. Copy Code Snippets
Click the "Copy" button on any code block in the documentation interface.

### 2. Test Before Integrating
Always test endpoints using the "Try It" tab before writing integration code.

### 3. Check Rate Limits
Monitor the `X-RateLimit-Remaining` header in responses.

### 4. Handle Errors Gracefully
Always implement proper error handling in your code.

### 5. Use Pagination
For large datasets, always use pagination parameters.

## 🔍 Troubleshooting

### Issue: "Unauthorized" Error

**Solution:**
- Check if token is valid
- Ensure token is prefixed with "Bearer "
- Verify token hasn't expired
- Check if user has required permissions

### Issue: "Too Many Requests" (429)

**Solution:**
- Wait for the time specified in `Retry-After` header
- Implement rate limiting in your client
- Consider caching responses

### Issue: "Validation Failed" (422)

**Solution:**
- Check the `errors` object in response
- Verify all required fields are present
- Ensure data types match requirements

### Issue: "Not Found" (404)

**Solution:**
- Verify the endpoint URL is correct
- Check if the resource ID exists
- Ensure you have permission to access the resource

## 📚 Additional Resources

- **Full Documentation:** `/account/api-documentation`
- **API README:** `Modules/RestAPI/API_README.md`
- **Implementation Summary:** `Modules/RestAPI/IMPLEMENTATION_SUMMARY.md`

## 🎓 Next Steps

1. ✅ Explore all available endpoints in the documentation
2. ✅ Test endpoints using the "Try It" feature
3. ✅ Implement authentication in your application
4. ✅ Build your first integration
5. ✅ Implement error handling and rate limiting
6. ✅ Monitor API usage and performance

## 💡 Best Practices

1. **Always use HTTPS** in production
2. **Store tokens securely** (never in client-side code)
3. **Implement exponential backoff** for retries
4. **Cache responses** when appropriate
5. **Validate input** before sending requests
6. **Log API interactions** for debugging
7. **Monitor rate limits** to avoid throttling
8. **Keep tokens fresh** by refreshing before expiry

## 🆘 Need Help?

- Check the inline documentation in the API interface
- Review code examples in multiple languages
- Contact your development team
- Refer to the comprehensive README files

---

**Happy Coding! 🚀**

*Last Updated: January 14, 2026*
