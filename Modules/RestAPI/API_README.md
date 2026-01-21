# WorkSuite REST API Documentation

## Overview

The WorkSuite REST API provides programmatic access to your WorkSuite data. This comprehensive API allows you to integrate WorkSuite with your applications, automate workflows, and build custom integrations.

## Base URL

```
https://your-domain.com/api/v1
```

## Authentication

The API uses Bearer token authentication. To authenticate your requests:

1. **Login to get your token:**
   ```bash
   POST /api/v1/auth/login
   Content-Type: application/json

   {
     "email": "user@example.com",
     "password": "your-password"
   }
   ```

2. **Use the token in subsequent requests:**
   ```bash
   GET /api/v1/dashboard
   Authorization: Bearer your-token-here
   Content-Type: application/json
   ```

### Token Expiration

- Access tokens expire after 1 year by default
- Use the refresh endpoint to get a new token before expiration
- Tokens are revoked on logout

## Rate Limiting

API requests are rate-limited to prevent abuse:

- **Authenticated requests:** 60 requests per minute
- **Unauthenticated requests:** 30 requests per minute

Rate limit headers are included in all responses:
```
X-RateLimit-Limit: 60
X-RateLimit-Remaining: 59
X-RateLimit-Reset: 1642089600
```

## Request Format

All requests should include these headers:

```
Content-Type: application/json
Accept: application/json
X-Requested-With: XMLHttpRequest
```

For authenticated endpoints, also include:
```
Authorization: Bearer your-token-here
```

## Response Format

All API responses follow a consistent format:

### Success Response
```json
{
  "status": "success",
  "message": "Operation completed successfully",
  "data": {
    // Response data here
  }
}
```

### Error Response
```json
{
  "status": "error",
  "message": "Error description",
  "errors": {
    // Validation errors or additional error details
  }
}
```

### Paginated Response
```json
{
  "status": "success",
  "message": "Data retrieved successfully",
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

## HTTP Status Codes

The API uses standard HTTP status codes:

| Code | Description |
|------|-------------|
| 200 | OK - Request successful |
| 201 | Created - Resource created successfully |
| 204 | No Content - Request successful, no content to return |
| 400 | Bad Request - Invalid request parameters |
| 401 | Unauthorized - Authentication required or failed |
| 403 | Forbidden - Authenticated but not authorized |
| 404 | Not Found - Resource not found |
| 422 | Unprocessable Entity - Validation failed |
| 429 | Too Many Requests - Rate limit exceeded |
| 500 | Internal Server Error - Server error |

## Common Parameters

### Pagination

Most list endpoints support pagination:

```
GET /api/v1/projects?page=2&per_page=20
```

Parameters:
- `page` - Page number (default: 1)
- `per_page` - Items per page (default: 15, max: 100)

### Filtering

Filter results using query parameters:

```
GET /api/v1/tasks?status=open&priority=high
```

### Sorting

Sort results using the `sort` parameter:

```
GET /api/v1/projects?sort=-created_at
```

Use `-` prefix for descending order.

### Field Selection

Request specific fields only:

```
GET /api/v1/users?fields=id,name,email
```

## Error Handling

### Validation Errors

When validation fails, you'll receive a 422 status with detailed errors:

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

### Rate Limit Errors

When rate limit is exceeded:

```json
{
  "status": "error",
  "message": "Too many requests. Please try again later.",
  "retry_after": 45
}
```

## Best Practices

1. **Use HTTPS:** Always use HTTPS in production
2. **Store tokens securely:** Never expose tokens in client-side code
3. **Handle errors gracefully:** Implement proper error handling
4. **Respect rate limits:** Implement exponential backoff
5. **Cache when possible:** Cache responses to reduce API calls
6. **Use webhooks:** For real-time updates, use webhooks instead of polling
7. **Validate input:** Always validate data before sending
8. **Keep tokens fresh:** Refresh tokens before they expire

## Code Examples

### cURL

```bash
curl -X POST https://your-domain.com/api/v1/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"user@example.com","password":"password123"}'
```

### JavaScript (Fetch)

```javascript
const response = await fetch('https://your-domain.com/api/v1/dashboard', {
  method: 'GET',
  headers: {
    'Authorization': 'Bearer your-token-here',
    'Content-Type': 'application/json',
    'Accept': 'application/json'
  }
});

const data = await response.json();
```

### PHP

```php
$ch = curl_init('https://your-domain.com/api/v1/dashboard');
curl_setopt($ch, CURLOPT_HTTPHEADER, [
    'Authorization: Bearer your-token-here',
    'Content-Type: application/json',
    'Accept: application/json'
]);
curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);

$response = curl_exec($ch);
$data = json_decode($response, true);
curl_close($ch);
```

### Python

```python
import requests

headers = {
    'Authorization': 'Bearer your-token-here',
    'Content-Type': 'application/json',
    'Accept': 'application/json'
}

response = requests.get('https://your-domain.com/api/v1/dashboard', headers=headers)
data = response.json()
```

## Webhooks

Configure webhooks to receive real-time notifications:

1. Go to Settings > API Settings
2. Add your webhook URL
3. Select events to subscribe to
4. Verify webhook signature for security

## Support

For API support:
- Documentation: `/account/api-documentation`
- Email: support@worksuite.com
- GitHub Issues: https://github.com/worksuite/api/issues

## Changelog

### Version 1.0.0 (2026-01-14)
- Initial API release
- Authentication endpoints
- Resource CRUD operations
- Pagination support
- Rate limiting
- Comprehensive documentation

## License

This API is proprietary to WorkSuite. Unauthorized use is prohibited.
