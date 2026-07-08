# AgriFlow API Documentation

Base URL: `https://agriflow.ginxproduction.com`

Backend folder: `Agriflow-API/`

## Response Format

Standard success response:

```json
{
  "success": true,
  "message": "Request completed successfully.",
  "data": {}
}
```

Standard error response:

```json
{
  "success": false,
  "message": "Readable error message.",
  "errors": {}
}
```

Several endpoints still include legacy top-level keys such as `user`, `token`, `farms`, `crops`, `reports`, `stats`, or `status` so the current Flutter screens remain compatible while the API is being cleaned up.

## Authentication

### POST `/login.php`

Body:

```text
username=admin
password=admin123
```

Success data:

```json
{
  "user": {
    "id": 1,
    "username": "admin",
    "email": "admin@agriflow.com",
    "full_name": "Admin User",
    "role": "admin"
  },
  "token": "generated-session-token"
}
```

Notes:
- Accepts username or email in the `username` field.
- Uses `password_verify()` against bcrypt hashes.
- The token is generated but not yet validated by protected endpoints.

### POST `/signup.php`

Body:

```text
username=farmer
email=farmer@example.com
password=password123
```

Creates a farmer account.

## Farmer Endpoints

### GET `/get_dashboard_stats.php?user_id={id}`

Returns farm/crop/expense/harvest totals and recent crops for the farmer.

### GET `/get_farms.php?user_id={id}`

Returns farms owned by the farmer.

### POST `/add_farm.php`

Body:

```text
user_id=2
farm_name=Demo Farm
location=Laguna
size=1.50
```

### GET `/get_crops.php?user_id={id}`

Returns crops from the farmer's farms.

### POST `/add_crop.php`

Body:

```text
farm_id=1
crop_name=Rice
planting_date=2026-07-01
expected_harvest=2026-10-01
status=Growing
```

### GET `/get_reports.php?user_id={id}`

Returns per-farm expense totals.

### POST `/add_expense.php`

Body:

```text
farm_id=1
description=Fertilizer
amount=2500
expense_date=2026-07-08
```

## Admin Endpoints

### GET `/admin_stats.php`

Returns system totals and recent activity.

### GET `/admin_get_users.php`

Returns users with farm counts.

### GET `/admin_get_farms.php`

Returns all farms with owner and crop count.

### GET `/admin_get_crops.php`

Returns all crops with farm and owner names.

### GET `/admin_get_reports.php`

Returns per-farm reports and summary totals.

## Protected Utility Files

The following files are blocked from public web access by `Agriflow-API/.htaccess`:

```text
setup_database.php
fix_admin.php
setup.sql
```

Use these only in a controlled local setup or deployment maintenance flow.

## Known API Limitations

- Password reset endpoints are not present in `Agriflow-API/`.
- API tokens are returned on login but are not yet required by other endpoints.
- Admin endpoints currently do not enforce server-side role authorization.
- Some legacy top-level response keys remain for Flutter compatibility.
