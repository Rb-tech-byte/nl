# API Token Management

## Overview

The API Token Management feature provides a comprehensive interface for generating, managing, and revoking API access tokens for the WorkSuite REST API.

## Features

### For All Users
- **Generate Personal Tokens**: Create API tokens for your own account
- **Token Statistics**: View real-time statistics about your tokens
- **Token Management**: View all your active and expired tokens
- **Revoke Tokens**: Revoke individual tokens or all tokens at once
- **Expiration Control**: Set custom expiration periods (7 to 365 days)
- **Last Used Tracking**: See when each token was last used

### For Administrators
- **Generate Tokens for Users**: Create API tokens for any user in the system
- **User Selection**: Easy dropdown to select users
- **Centralized Management**: Manage tokens across the organization

## Access

### URL
- **Token Management**: `/account/api-tokens`
- **API Documentation**: `/account/api-documentation`

### Navigation
- From the API Documentation page, click the **"Manage API Tokens"** button in the header
- Or navigate directly to `/account/api-tokens`

## How to Generate a Token

### For Your Own Account

1. Navigate to **Account > API Tokens**
2. In the "Generate New API Token" section:
   - Enter a **Token Name** (e.g., "Mobile App Token", "Integration Token")
   - Select **Expiration Period** (7, 30, 90, 180, or 365 days)
3. Click **"Generate Token"**
4. **IMPORTANT**: Copy the token immediately - you won't be able to see it again!
5. Use the token in your API requests with the `Authorization: Bearer {token}` header

### For Another User (Admin Only)

1. Navigate to **Account > API Tokens**
2. Click the **"Generate for User"** tab
3. Select the user from the dropdown
4. Enter a token name and expiration period
5. Click **"Generate Token for User"**
6. Copy the token and share it securely with the user

## Token Information

Each token displays:
- **Name**: Custom name you assigned
- **Status**: Active or Expired
- **Created**: When the token was generated
- **Last Used**: Last time the token was used (or "Never")
- **Expires**: Expiration date and time

## Token Statistics

The dashboard shows:
- **Total Tokens**: All tokens you've created
- **Active Tokens**: Currently valid tokens
- **Expired Tokens**: Tokens that have passed their expiration date
- **Never Used**: Tokens that haven't been used yet

## Revoking Tokens

### Revoke Individual Token
1. Find the token in your list
2. Click the **"Revoke"** button
3. Confirm the action
4. The token will be immediately invalidated

### Revoke All Tokens
1. Click the **"Revoke All"** button at the top
2. Optionally check "Keep current session token" to preserve your current session
3. Confirm the action
4. All tokens (except optionally the current one) will be revoked

## Using Your Token

### In API Requests

```bash
curl -X GET https://your-domain.com/api/v1/dashboard \
  -H "Authorization: Bearer YOUR_TOKEN_HERE" \
  -H "Accept: application/json"
```

### In JavaScript

```javascript
fetch('https://your-domain.com/api/v1/dashboard', {
  headers: {
    'Authorization': 'Bearer YOUR_TOKEN_HERE',
    'Accept': 'application/json'
  }
})
.then(response => response.json())
.then(data => console.log(data));
```

### In the API Documentation Tester

1. Go to API Documentation
2. Click on any endpoint
3. Go to the "Try It" tab
4. Paste your token in the "Authorization Token" field
5. Click "Send Request"

## Security Best Practices

1. **Keep Tokens Secure**: Treat tokens like passwords - never share them publicly
2. **Use Descriptive Names**: Name tokens based on their purpose (e.g., "Production Server", "Mobile App")
3. **Set Appropriate Expiration**: Use shorter expiration periods for sensitive operations
4. **Revoke Unused Tokens**: Regularly review and revoke tokens you're no longer using
5. **Rotate Tokens**: Periodically generate new tokens and revoke old ones
6. **Monitor Usage**: Check the "Last Used" field to identify potentially compromised tokens

## Technical Details

- **Authentication Method**: Laravel Sanctum
- **Token Format**: `{token_id}|{hash}`
- **Storage**: Tokens are stored in the `personal_access_tokens` table
- **Expiration**: Tokens automatically expire based on the set period
- **Abilities**: All tokens have full API access (`*` ability)

## API Endpoints

The token management system provides the following endpoints:

- `GET /account/api-tokens` - View token management page
- `GET /account/api-tokens/stats` - Get token statistics
- `POST /account/api-tokens/generate` - Generate new token
- `DELETE /account/api-tokens/revoke/{id}` - Revoke specific token
- `POST /account/api-tokens/revoke-all` - Revoke all tokens
- `POST /account/api-tokens/generate-for-user` - Generate token for user (Admin)
- `GET /account/api-tokens/get-users` - Get user list (Admin)

## Troubleshooting

### Token Not Working
- Verify the token is still active (not expired)
- Check that you're including the `Bearer ` prefix
- Ensure the token hasn't been revoked
- Verify the user account is still active

### Can't See My Token
- Tokens are only shown once during generation
- If you lost a token, revoke it and generate a new one

### Permission Denied
- Ensure the user account has the necessary permissions
- Check that the token hasn't expired
- Verify the API endpoint requires authentication

## Support

For issues or questions:
1. Check the API Documentation at `/account/api-documentation`
2. Review this README
3. Contact your system administrator

---

**Last Updated**: January 2026
**Version**: 1.0.0
