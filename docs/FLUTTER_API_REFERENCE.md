# AgriFlow Flutter API Reference

This document is a simple API reference for the future Flutter app.

Current API status: backend foundation, minimal Sanctum authentication, crop catalog API, farmer profile API, farmer farm management API, farmer crop record API, farmer inventory API, farmer finance API, farmer dashboard summary API, farmer notifications API, admin dashboard summary API, admin read-only monitoring APIs, and admin notification management API. Full admin CRUD endpoints are not implemented yet.

## Base URL

Local development examples:

```text
http://127.0.0.1:8000/api/v1
```

Android emulator example:

```text
http://10.0.2.2:8000/api/v1
```

Physical device example:

```text
http://YOUR_COMPUTER_LAN_IP:8000/api/v1
```

Use the actual Laravel server host and port from `php artisan serve`.

## Headers

For public endpoints:

```http
Accept: application/json
Content-Type: application/json
```

For protected endpoints:

```http
Accept: application/json
Content-Type: application/json
Authorization: Bearer <access_token>
```

AgriFlow uses Laravel Sanctum for API authentication. The Flutter app should store the token securely after a successful login or registration response.

## Standard Response Shape

Most protected API responses should use:

```json
{
  "data": {}
}
```

Validation errors from Laravel usually use:

```json
{
  "message": "The given data was invalid.",
  "errors": {
    "field": [
      "Validation message."
    ]
  }
}
```

## Common Status Codes

| Code | Meaning |
| --- | --- |
| `200` | Request succeeded |
| `201` | Resource created |
| `401` | Missing or invalid authentication token |
| `403` | Authenticated but not allowed for this role |
| `404` | Resource not found |
| `422` | Validation error |
| `500` | Server error |

## Current Foundation Endpoints

### Health Check

Checks if the API is reachable.

```http
GET /status
```

Example response:

```json
{
  "status": "ok",
  "name": "AgriFlow"
}
```

Flutter use:

- App startup server check
- Debug connectivity check

### Authenticated User

Returns the currently authenticated user.

```http
GET /user
Authorization: Bearer <access_token>
```

Example response:

```json
{
  "data": {
    "id": 1,
    "name": "Test User",
    "email": "test@example.com",
    "phone_number": null,
    "role": "admin"
  }
}
```

Flutter use:

- Restore logged-in session
- Decide whether to show admin or farmer navigation
- Display basic account profile data

### Admin Status

Checks if the authenticated user can access admin routes.

```http
GET /admin/status
Authorization: Bearer <access_token>
```

Required role:

```text
admin
```

Example response:

```json
{
  "data": {
    "area": "admin",
    "message": "Admin API foundation is ready."
  }
}
```

Possible errors:

- `401` if no valid token is provided
- `403` if the user is not an admin

### Farmer Status

Checks if the authenticated user can access farmer routes.

```http
GET /farmer/status
Authorization: Bearer <access_token>
```

Required role:

```text
farmer
```

Example response:

```json
{
  "data": {
    "area": "farmer",
    "message": "Farmer API foundation is ready."
  }
}
```

Possible errors:

- `401` if no valid token is provided
- `403` if the user is not a farmer

## Authentication Endpoints

### Register

Registers a new farmer account, creates the related farmer profile, and returns a Sanctum token.

```http
POST /auth/register
```

Request:

```json
{
  "name": "Ana Farmer",
  "email": "farmer@example.com",
  "password": "password",
  "password_confirmation": "password",
  "phone_number": "09171234567",
  "first_name": "Ana",
  "last_name": "Farmer",
  "contact_number": "09171234567",
  "barangay": "San Isidro",
  "municipality": "Sample Town",
  "province": "Sample Province",
  "device_name": "Pixel 8"
}
```

Required fields:

- `name`
- `email`
- `password`
- `password_confirmation`

Optional profile fields:

- `phone_number`
- `first_name`
- `middle_name`
- `last_name`
- `suffix`
- `gender`
- `birthdate`
- `contact_number`
- `address`
- `barangay`
- `municipality`
- `province`
- `device_name`

Example response:

```json
{
  "data": {
    "token": "plain-text-sanctum-token",
    "user": {
      "id": 1,
      "name": "Farmer User",
      "email": "farmer@example.com",
      "phone_number": "09171234567",
      "role": "farmer"
    }
  }
}
```

### Login

Logs in an existing user and returns a Sanctum token.

```http
POST /auth/login
```

Request:

```json
{
  "email": "farmer@example.com",
  "password": "password",
  "device_name": "Pixel 8"
}
```

Example response:

```json
{
  "data": {
    "token": "plain-text-sanctum-token",
    "user": {
      "id": 1,
      "name": "Farmer User",
      "email": "farmer@example.com",
      "phone_number": "09171234567",
      "role": "farmer"
    }
  }
}
```

Invalid credentials return a `422` validation response with an `email` error.

### Logout

Revokes only the current Sanctum token.

```http
POST /auth/logout
Authorization: Bearer <access_token>
```

Example response:

```json
{
  "data": {
    "message": "Logged out successfully."
  }
}
```

After logout, the same token can no longer access protected endpoints.

## Crop Catalog Endpoint

The crop catalog endpoint is public so Flutter can load dropdown choices before or after login.

### List Active Crops

```http
GET /crops
```

Example response:

```json
{
  "data": [
    {
      "id": 1,
      "name": "Rice",
      "description": "Staple grain crop commonly grown in irrigated and rainfed fields.",
      "growing_season": "Wet and dry season",
      "expected_duration_days": 120,
      "is_active": true
    }
  ]
}
```

## Farmer Profile Endpoints

All farmer endpoints require:

```http
Authorization: Bearer <access_token>
```

The authenticated user must have the `farmer` role.

### View Farmer Profile

```http
GET /farmer/profile
```

Example response:

```json
{
  "data": {
    "id": 1,
    "user_id": 2,
    "first_name": "Ana",
    "middle_name": null,
    "last_name": "Farmer",
    "suffix": null,
    "gender": "female",
    "birthdate": "2000-01-15",
    "contact_number": "09171234567",
    "address": "Sample address",
    "barangay": "San Isidro",
    "municipality": "Sample Town",
    "province": "Sample Province",
    "status": "active",
    "created_at": "2026-07-09T01:00:00.000000Z",
    "updated_at": "2026-07-09T01:00:00.000000Z"
  }
}
```

### Update Farmer Profile

```http
PUT /farmer/profile
```

Request:

```json
{
  "first_name": "Ana",
  "middle_name": null,
  "last_name": "Farmer",
  "suffix": null,
  "gender": "female",
  "birthdate": "2000-01-15",
  "contact_number": "09171234567",
  "address": "Sample address",
  "barangay": "San Isidro",
  "municipality": "Sample Town",
  "province": "Sample Province"
}
```

## Farmer Farm Endpoints

Farm records are scoped to the authenticated farmer. A farmer cannot view, update, or delete another farmer's farm.

### List Farms

```http
GET /farmer/farms
```

Example response:

```json
{
  "data": [
    {
      "id": 1,
      "farmer_profile_id": 1,
      "farm_name": "Demo Rice Farm",
      "farm_type": "rice field",
      "location_description": "Near the irrigation canal",
      "barangay": "San Isidro",
      "municipality": "Sample Town",
      "province": "Sample Province",
      "total_area": "1.75",
      "area_unit": "hectare",
      "latitude": "14.1234567",
      "longitude": "121.1234567",
      "ownership_type": "owned",
      "status": "active",
      "created_at": "2026-07-09T01:00:00.000000Z",
      "updated_at": "2026-07-09T01:00:00.000000Z"
    }
  ]
}
```

### Create Farm

```http
POST /farmer/farms
```

Request:

```json
{
  "farm_name": "Demo Rice Farm",
  "farm_type": "rice field",
  "location_description": "Near the irrigation canal",
  "barangay": "San Isidro",
  "municipality": "Sample Town",
  "province": "Sample Province",
  "total_area": 1.75,
  "area_unit": "hectare",
  "latitude": 14.1234567,
  "longitude": 121.1234567,
  "ownership_type": "owned",
  "status": "active"
}
```

### View Farm

```http
GET /farmer/farms/{farm}
```

Returns `404` if the farm does not belong to the authenticated farmer.

### Update Farm

```http
PUT /farmer/farms/{farm}
```

Request may include any farm fields:

```json
{
  "farm_name": "Updated Rice Farm",
  "status": "inactive"
}
```

### Delete Farm

```http
DELETE /farmer/farms/{farm}
```

Example response:

```json
{
  "data": {
    "message": "Farm deleted successfully."
  }
}
```

## Farmer Crop Record Endpoints

Crop records are scoped through the farmer's own farms. A farmer cannot create records for another farmer's farm, and cannot view, update, or delete another farmer's crop records.

Suggested flexible statuses:

- `planted`
- `growing`
- `ready_for_harvest`
- `harvested`
- `failed`

### List Crop Records

```http
GET /farmer/crop-records
Authorization: Bearer <access_token>
```

Example response:

```json
{
  "data": [
    {
      "id": 1,
      "farm_id": 1,
      "crop_id": 1,
      "crop": {
        "id": 1,
        "name": "Rice",
        "description": "Staple grain crop commonly grown in irrigated and rainfed fields.",
        "growing_season": "Wet and dry season",
        "expected_duration_days": 120,
        "is_active": true
      },
      "planting_date": "2026-07-01",
      "expected_harvest_date": "2026-10-01",
      "actual_harvest_date": null,
      "status": "planted",
      "area_planted": "1.25",
      "area_unit": "hectare",
      "notes": "Initial planting record.",
      "created_at": "2026-07-09T01:00:00.000000Z",
      "updated_at": "2026-07-09T01:00:00.000000Z"
    }
  ]
}
```

### Create Crop Record

```http
POST /farmer/crop-records
Authorization: Bearer <access_token>
```

Request:

```json
{
  "farm_id": 1,
  "crop_id": 1,
  "planting_date": "2026-07-01",
  "expected_harvest_date": "2026-10-01",
  "actual_harvest_date": null,
  "status": "planted",
  "area_planted": 1.25,
  "notes": "Initial planting record."
}
```

### View Crop Record

```http
GET /farmer/crop-records/{cropRecord}
Authorization: Bearer <access_token>
```

Returns `404` if the crop record is not connected to one of the authenticated farmer's farms.

### Update Crop Record

```http
PUT /farmer/crop-records/{cropRecord}
Authorization: Bearer <access_token>
```

Request may include any crop record fields:

```json
{
  "status": "growing",
  "notes": "Healthy crop growth observed."
}
```

### Delete Crop Record

```http
DELETE /farmer/crop-records/{cropRecord}
Authorization: Bearer <access_token>
```

Example response:

```json
{
  "data": {
    "message": "Crop record deleted successfully."
  }
}
```

## Farmer Inventory Endpoints

Inventory records are scoped to the authenticated farmer profile. If `farm_id` is provided, it must belong to one of the authenticated farmer's farms.

Suggested flexible categories:

- `seeds`
- `fertilizer`
- `pesticide`
- `tools`
- `equipment`
- `harvested_goods`
- `other`

Suggested flexible statuses:

- `available`
- `low_stock`
- `out_of_stock`
- `expired`

The API exposes `is_low_stock` as `true` when `quantity` is less than or equal to `low_stock_threshold`.

### List Inventory Items

```http
GET /farmer/inventory-items
Authorization: Bearer <access_token>
```

Example response:

```json
{
  "data": [
    {
      "id": 1,
      "farmer_profile_id": 1,
      "farm_id": 1,
      "farm": {
        "id": 1,
        "farmer_profile_id": 1,
        "farm_name": "Demo Rice Farm",
        "farm_type": "rice field",
        "location_description": "Near the irrigation canal",
        "barangay": "San Isidro",
        "municipality": "Sample Town",
        "province": "Sample Province",
        "total_area": "1.75",
        "area_unit": "hectare",
        "latitude": "14.1234567",
        "longitude": "121.1234567",
        "ownership_type": "owned",
        "status": "active",
        "created_at": "2026-07-09T01:00:00.000000Z",
        "updated_at": "2026-07-09T01:00:00.000000Z"
      },
      "item_name": "Rice Seeds",
      "category": "seeds",
      "quantity": "10.00",
      "unit": "kg",
      "low_stock_threshold": "3.00",
      "expiration_date": "2026-12-31",
      "notes": "Seed stock for next planting cycle.",
      "status": "available",
      "is_low_stock": false,
      "created_at": "2026-07-09T01:00:00.000000Z",
      "updated_at": "2026-07-09T01:00:00.000000Z"
    }
  ]
}
```

### Create Inventory Item

```http
POST /farmer/inventory-items
Authorization: Bearer <access_token>
```

Request:

```json
{
  "farm_id": 1,
  "item_name": "Rice Seeds",
  "category": "seeds",
  "quantity": 10,
  "unit": "kg",
  "low_stock_threshold": 3,
  "expiration_date": "2026-12-31",
  "notes": "Seed stock for next planting cycle.",
  "status": "available"
}
```

`farm_id` is optional. Send `null` or omit it when the item is not tied to a specific farm.

### View Inventory Item

```http
GET /farmer/inventory-items/{inventoryItem}
Authorization: Bearer <access_token>
```

Returns `404` if the inventory item does not belong to the authenticated farmer.

### Update Inventory Item

```http
PUT /farmer/inventory-items/{inventoryItem}
Authorization: Bearer <access_token>
```

Request may include any inventory item fields:

```json
{
  "quantity": 2,
  "low_stock_threshold": 5,
  "status": "low_stock"
}
```

Example response:

```json
{
  "data": {
    "id": 1,
    "farmer_profile_id": 1,
    "farm_id": 1,
    "farm": {
      "id": 1,
      "farmer_profile_id": 1,
      "farm_name": "Demo Rice Farm",
      "farm_type": "rice field",
      "location_description": "Near the irrigation canal",
      "barangay": "San Isidro",
      "municipality": "Sample Town",
      "province": "Sample Province",
      "total_area": "1.75",
      "area_unit": "hectare",
      "latitude": "14.1234567",
      "longitude": "121.1234567",
      "ownership_type": "owned",
      "status": "active",
      "created_at": "2026-07-09T01:00:00.000000Z",
      "updated_at": "2026-07-09T01:00:00.000000Z"
    },
    "item_name": "Rice Seeds",
    "category": "seeds",
    "quantity": "2.00",
    "unit": "kg",
    "low_stock_threshold": "5.00",
    "expiration_date": "2026-12-31",
    "notes": "Seed stock for next planting cycle.",
    "status": "low_stock",
    "is_low_stock": true,
    "created_at": "2026-07-09T01:00:00.000000Z",
    "updated_at": "2026-07-09T02:00:00.000000Z"
  }
}
```

### Delete Inventory Item

```http
DELETE /farmer/inventory-items/{inventoryItem}
Authorization: Bearer <access_token>
```

Example response:

```json
{
  "data": {
    "message": "Inventory item deleted successfully."
  }
}
```

## Farmer Finance Endpoints

Expense and income records are scoped to the authenticated farmer profile. If `farm_id` is provided, it must belong to the authenticated farmer. If `crop_record_id` is provided, it must belong to one of the authenticated farmer's farms.

### Expense Categories

Suggested flexible expense categories:

- `seeds`
- `fertilizer`
- `pesticide`
- `labor`
- `equipment`
- `transportation`
- `irrigation`
- `maintenance`
- `other`

### List Expenses

```http
GET /farmer/expenses
Authorization: Bearer <access_token>
```

Example response:

```json
{
  "data": [
    {
      "id": 1,
      "farmer_profile_id": 1,
      "farm_id": 1,
      "farm": {
        "id": 1,
        "farmer_profile_id": 1,
        "farm_name": "Demo Rice Farm",
        "farm_type": "rice field",
        "location_description": "Near the irrigation canal",
        "barangay": "San Isidro",
        "municipality": "Sample Town",
        "province": "Sample Province",
        "total_area": "1.75",
        "area_unit": "hectare",
        "latitude": "14.1234567",
        "longitude": "121.1234567",
        "ownership_type": "owned",
        "status": "active",
        "created_at": "2026-07-09T01:00:00.000000Z",
        "updated_at": "2026-07-09T01:00:00.000000Z"
      },
      "crop_record_id": 1,
      "crop_record": {
        "id": 1,
        "farm_id": 1,
        "crop_id": 1,
        "crop": {
          "id": 1,
          "name": "Rice",
          "description": "Staple grain crop commonly grown in irrigated and rainfed fields.",
          "growing_season": "Wet and dry season",
          "expected_duration_days": 120,
          "is_active": true
        },
        "planting_date": "2026-07-01",
        "expected_harvest_date": "2026-10-01",
        "actual_harvest_date": null,
        "status": "planted",
        "area_planted": "1.25",
        "area_unit": "hectare",
        "notes": "Initial planting record.",
        "created_at": "2026-07-09T01:00:00.000000Z",
        "updated_at": "2026-07-09T01:00:00.000000Z"
      },
      "category": "fertilizer",
      "amount": "1250.00",
      "expense_date": "2026-07-09",
      "status": "recorded",
      "notes": "Fertilizer purchase.",
      "created_at": "2026-07-09T01:00:00.000000Z",
      "updated_at": "2026-07-09T01:00:00.000000Z"
    }
  ]
}
```

### Create Expense

```http
POST /farmer/expenses
Authorization: Bearer <access_token>
```

Request:

```json
{
  "farm_id": 1,
  "crop_record_id": 1,
  "category": "fertilizer",
  "amount": 1250,
  "expense_date": "2026-07-09",
  "notes": "Fertilizer purchase."
}
```

`farm_id` and `crop_record_id` are optional.

### View Expense

```http
GET /farmer/expenses/{expense}
Authorization: Bearer <access_token>
```

Returns `404` if the expense does not belong to the authenticated farmer.

### Update Expense

```http
PUT /farmer/expenses/{expense}
Authorization: Bearer <access_token>
```

Request may include any expense fields:

```json
{
  "category": "labor",
  "amount": 750,
  "expense_date": "2026-07-10",
  "notes": "Updated labor expense."
}
```

### Delete Expense

```http
DELETE /farmer/expenses/{expense}
Authorization: Bearer <access_token>
```

Example response:

```json
{
  "data": {
    "message": "Expense deleted successfully."
  }
}
```

### Income Sources And Categories

Suggested flexible income sources and categories:

- `crop_sale`
- `subsidy`
- `service`
- `other`

### List Incomes

```http
GET /farmer/incomes
Authorization: Bearer <access_token>
```

Example response:

```json
{
  "data": [
    {
      "id": 1,
      "farmer_profile_id": 1,
      "farm_id": 1,
      "farm": {
        "id": 1,
        "farmer_profile_id": 1,
        "farm_name": "Demo Rice Farm",
        "farm_type": "rice field",
        "location_description": "Near the irrigation canal",
        "barangay": "San Isidro",
        "municipality": "Sample Town",
        "province": "Sample Province",
        "total_area": "1.75",
        "area_unit": "hectare",
        "latitude": "14.1234567",
        "longitude": "121.1234567",
        "ownership_type": "owned",
        "status": "active",
        "created_at": "2026-07-09T01:00:00.000000Z",
        "updated_at": "2026-07-09T01:00:00.000000Z"
      },
      "crop_record_id": 1,
      "crop_record": {
        "id": 1,
        "farm_id": 1,
        "crop_id": 1,
        "crop": {
          "id": 1,
          "name": "Rice",
          "description": "Staple grain crop commonly grown in irrigated and rainfed fields.",
          "growing_season": "Wet and dry season",
          "expected_duration_days": 120,
          "is_active": true
        },
        "planting_date": "2026-07-01",
        "expected_harvest_date": "2026-10-01",
        "actual_harvest_date": null,
        "status": "planted",
        "area_planted": "1.25",
        "area_unit": "hectare",
        "notes": "Initial planting record.",
        "created_at": "2026-07-09T01:00:00.000000Z",
        "updated_at": "2026-07-09T01:00:00.000000Z"
      },
      "source": "crop_sale",
      "category": "crop_sale",
      "amount": "8500.00",
      "income_date": "2026-07-09",
      "status": "recorded",
      "notes": "Rice harvest sale.",
      "created_at": "2026-07-09T01:00:00.000000Z",
      "updated_at": "2026-07-09T01:00:00.000000Z"
    }
  ]
}
```

### Create Income

```http
POST /farmer/incomes
Authorization: Bearer <access_token>
```

Request:

```json
{
  "farm_id": 1,
  "crop_record_id": 1,
  "source": "crop_sale",
  "category": "crop_sale",
  "amount": 8500,
  "income_date": "2026-07-09",
  "notes": "Rice harvest sale."
}
```

`farm_id` and `crop_record_id` are optional. `category` is optional.

### View Income

```http
GET /farmer/incomes/{income}
Authorization: Bearer <access_token>
```

Returns `404` if the income does not belong to the authenticated farmer.

### Update Income

```http
PUT /farmer/incomes/{income}
Authorization: Bearer <access_token>
```

Request may include any income fields:

```json
{
  "source": "subsidy",
  "category": "subsidy",
  "amount": 5000,
  "income_date": "2026-07-10",
  "notes": "Updated subsidy income."
}
```

### Delete Income

```http
DELETE /farmer/incomes/{income}
Authorization: Bearer <access_token>
```

Example response:

```json
{
  "data": {
    "message": "Income deleted successfully."
  }
}
```

## Farmer Dashboard Endpoint

The farmer dashboard endpoint returns lightweight summary data computed from the authenticated farmer's farms, crop records, inventory items, expenses, and incomes. It does not use a reports table.

```http
GET /farmer/dashboard
Authorization: Bearer <access_token>
```

Example response:

```json
{
  "data": {
    "summary": {
      "farms_count": 3,
      "active_farms_count": 2,
      "crop_records_count": 5,
      "active_crop_records_count": 3,
      "ready_for_harvest_count": 1,
      "harvested_crop_records_count": 1,
      "failed_crop_records_count": 1,
      "inventory_items_count": 4,
      "low_stock_items_count": 1,
      "total_expenses": "1250.50",
      "total_incomes": "3500.25",
      "net_income": "2249.75",
      "monthly_expenses": "550.00",
      "monthly_incomes": "1500.00",
      "monthly_net_income": "950.00"
    },
    "crop_status_summary": {
      "planted": 1,
      "growing": 1,
      "ready_for_harvest": 1,
      "harvested": 1,
      "failed": 1
    },
    "inventory_summary": {
      "total_items": 4,
      "low_stock_items": 1,
      "out_of_stock_items": 1,
      "expired_items": 1
    },
    "finance_summary": {
      "total_expenses": "1250.50",
      "total_incomes": "3500.25",
      "net_income": "2249.75",
      "monthly_expenses": "550.00",
      "monthly_incomes": "1500.00",
      "monthly_net_income": "950.00"
    },
    "recent_crop_records": [],
    "low_stock_items": [],
    "upcoming_harvests": [],
    "recent_expenses": [],
    "recent_incomes": []
  }
}
```

List sections return up to five records each and use the same resource shape as their related endpoints.

## Farmer Notification Endpoints

Farmer notification endpoints return only notifications owned by the authenticated farmer user. These use AgriFlow's `system_notifications` table and do not send SMS, push, or email notifications.

Suggested flexible notification types:

- `general`
- `crop_reminder`
- `inventory_alert`
- `admin_announcement`
- `system`

### List Notifications

```http
GET /farmer/notifications
Authorization: Bearer <access_token>
```

Unread notifications are listed first, then latest notifications.

Example response:

```json
{
  "data": [
    {
      "id": 1,
      "user_id": 2,
      "title": "Low inventory alert",
      "message": "Rice seeds are below the low-stock threshold.",
      "type": "inventory_alert",
      "data": {
        "inventory_item_id": 5
      },
      "read_at": null,
      "is_read": false,
      "created_at": "2026-07-09T01:00:00.000000Z",
      "updated_at": "2026-07-09T01:00:00.000000Z"
    }
  ]
}
```

### View Notification

```http
GET /farmer/notifications/{systemNotification}
Authorization: Bearer <access_token>
```

Returns `404` if the notification does not belong to the authenticated farmer user.

### Mark Notification As Read

```http
PATCH /farmer/notifications/{systemNotification}/read
Authorization: Bearer <access_token>
```

Example response:

```json
{
  "data": {
    "id": 1,
    "user_id": 2,
    "title": "Low inventory alert",
    "message": "Rice seeds are below the low-stock threshold.",
    "type": "inventory_alert",
    "data": {
      "inventory_item_id": 5
    },
    "read_at": "2026-07-09T02:00:00.000000Z",
    "is_read": true,
    "created_at": "2026-07-09T01:00:00.000000Z",
    "updated_at": "2026-07-09T02:00:00.000000Z"
  }
}
```

### Mark All Notifications As Read

```http
PATCH /farmer/notifications/read-all
Authorization: Bearer <access_token>
```

Example response:

```json
{
  "data": {
    "message": "Notifications marked as read.",
    "updated_count": 3
  }
}
```

## Planned Farmer Endpoints

No additional farmer endpoints are planned in this backend foundation sequence yet.

Future farmer routes should live under:

```text
/farmer
```

Suggested resources:

- none yet

## Admin Dashboard Endpoint

The admin dashboard endpoint returns system-wide summary data computed from users, farmer profiles, farms, crop records, inventory items, expenses, incomes, and system notifications. It does not use a reports table.

```http
GET /admin/dashboard
Authorization: Bearer <access_token>
```

Required role:

```text
admin
```

Example response:

```json
{
  "data": {
    "summary": {
      "farmers_count": 3,
      "active_farmers_count": 2,
      "farms_count": 3,
      "active_farms_count": 2,
      "crop_records_count": 5,
      "active_crop_records_count": 3,
      "ready_for_harvest_count": 1,
      "harvested_crop_records_count": 1,
      "failed_crop_records_count": 1,
      "inventory_items_count": 4,
      "low_stock_items_count": 1,
      "total_expenses": "1250.50",
      "total_incomes": "3500.25",
      "net_income": "2249.75",
      "monthly_expenses": "550.00",
      "monthly_incomes": "1500.00",
      "monthly_net_income": "950.00",
      "notifications_count": 3,
      "unread_notifications_count": 2
    },
    "crop_status_summary": {
      "planted": 1,
      "growing": 1,
      "ready_for_harvest": 1,
      "harvested": 1,
      "failed": 1
    },
    "inventory_summary": {
      "total_items": 4,
      "low_stock_items": 1,
      "out_of_stock_items": 1,
      "expired_items": 1
    },
    "finance_summary": {
      "total_expenses": "1250.50",
      "total_incomes": "3500.25",
      "net_income": "2249.75",
      "monthly_expenses": "550.00",
      "monthly_incomes": "1500.00",
      "monthly_net_income": "950.00"
    },
    "recent_farmers": [],
    "recent_farms": [],
    "recent_crop_records": [],
    "low_stock_items": [],
    "recent_expenses": [],
    "recent_incomes": [],
    "recent_notifications": []
  }
}
```

List sections return up to five records each and use the same resource shape as their related endpoints.

## Admin Monitoring Endpoints

Admin monitoring endpoints are read-only and system-wide. They require an authenticated Sanctum token for a user with the `admin` role.

List endpoints are paginated and may accept:

- `page`
- `per_page`, capped at 50

Paginated list responses use Laravel's standard resource pagination shape:

```json
{
  "data": [],
  "links": {},
  "meta": {}
}
```

### Farmer Profiles

```http
GET /admin/farmers
GET /admin/farmers/{farmerProfile}
Authorization: Bearer <access_token>
```

Filters:

- `search`
- `status`

Example list request:

```http
GET /admin/farmers?search=ana&status=active
Authorization: Bearer <access_token>
```

### Farms

```http
GET /admin/farms
GET /admin/farms/{farm}
Authorization: Bearer <access_token>
```

Filters:

- `farmer_profile_id`
- `status`
- `farm_type`
- `barangay`
- `municipality`
- `province`

### Crop Records

```http
GET /admin/crop-records
GET /admin/crop-records/{cropRecord}
Authorization: Bearer <access_token>
```

Filters:

- `status`
- `farm_id`
- `crop_id`

### Inventory Items

```http
GET /admin/inventory-items
GET /admin/inventory-items/{inventoryItem}
Authorization: Bearer <access_token>
```

Filters:

- `farmer_profile_id`
- `farm_id`
- `category`
- `status`
- `low_stock`, use `1` for items where quantity is less than or equal to the low-stock threshold

### Expenses

```http
GET /admin/expenses
GET /admin/expenses/{expense}
Authorization: Bearer <access_token>
```

Filters:

- `farmer_profile_id`
- `farm_id`
- `crop_record_id`
- `category`
- `date_from`
- `date_to`

### Incomes

```http
GET /admin/incomes
GET /admin/incomes/{income}
Authorization: Bearer <access_token>
```

Filters:

- `farmer_profile_id`
- `farm_id`
- `crop_record_id`
- `source`
- `category`
- `date_from`
- `date_to`

### Notifications

```http
GET /admin/notifications
GET /admin/notifications/{systemNotification}
Authorization: Bearer <access_token>
```

Filters:

- `type`
- `is_read`, use `1` for read or `0` for unread
- `search`

Example detail response:

```json
{
  "data": {
    "id": 1,
    "user_id": 2,
    "user": {
      "id": 2,
      "name": "Ana Farmer",
      "email": "farmer@example.com",
      "phone_number": "09171234567"
    },
    "title": "Low inventory alert",
    "message": "Rice seeds are below the low-stock threshold.",
    "type": "inventory_alert",
    "data": {
      "inventory_item_id": 5
    },
    "read_at": null,
    "is_read": false,
    "created_at": "2026-07-09T01:00:00.000000Z",
    "updated_at": "2026-07-09T01:00:00.000000Z"
  }
}
```

## Admin Notification Management Endpoints

Admin notification management endpoints create and manage in-app `system_notifications` records only. They do not send SMS, push notifications, or email.

All endpoints require:

```http
Authorization: Bearer <access_token>
```

Required role:

```text
admin
```

Supported `recipient_type` values:

- `single`
- `multiple`
- `all_farmers`

Flexible notification types:

- `general`
- `crop_reminder`
- `inventory_alert`
- `admin_announcement`
- `system`

### Create Notification For One Farmer

```http
POST /admin/notifications
Authorization: Bearer <access_token>
```

Request:

```json
{
  "recipient_type": "single",
  "user_id": 2,
  "title": "Farm monitoring reminder",
  "message": "Please update your crop monitoring records.",
  "type": "admin_announcement",
  "data": {
    "source": "admin"
  }
}
```

Example response:

```json
{
  "data": {
    "message": "Notifications created successfully.",
    "created_count": 1
  }
}
```

### Create Notifications For Multiple Farmers

```http
POST /admin/notifications
Authorization: Bearer <access_token>
```

Request:

```json
{
  "recipient_type": "multiple",
  "user_ids": [2, 3],
  "title": "Farm monitoring reminder",
  "message": "Please update your crop monitoring records.",
  "type": "admin_announcement",
  "data": {
    "source": "admin"
  }
}
```

Example response:

```json
{
  "data": {
    "message": "Notifications created successfully.",
    "created_count": 2
  }
}
```

### Create Notifications For All Farmers

```http
POST /admin/notifications
Authorization: Bearer <access_token>
```

Request:

```json
{
  "recipient_type": "all_farmers",
  "title": "Farm monitoring reminder",
  "message": "Please update your crop monitoring records.",
  "type": "admin_announcement",
  "data": {
    "source": "admin"
  }
}
```

Example response:

```json
{
  "data": {
    "message": "Notifications created successfully.",
    "created_count": 12
  }
}
```

### Update Notification

```http
PATCH /admin/notifications/{systemNotification}
Authorization: Bearer <access_token>
```

Request may include:

```json
{
  "title": "Updated reminder",
  "message": "Please update your farm records this week.",
  "type": "general",
  "data": {
    "source": "admin"
  },
  "read_at": null
}
```

The response uses the same notification resource shape as `GET /admin/notifications/{systemNotification}`.

### Delete Notification

```http
DELETE /admin/notifications/{systemNotification}
Authorization: Bearer <access_token>
```

Example response:

```json
{
  "data": {
    "message": "Notification deleted successfully."
  }
}
```

## Planned Admin Endpoints

The admin dashboard summary, read-only monitoring endpoints, and admin notification management endpoints are implemented. Full admin CRUD is not implemented yet.

Future admin routes should live under:

```text
/admin
```

Suggested resources:

- `POST /admin/...`
- `PUT /admin/...`
- `DELETE /admin/...`

## Flutter Client Notes

Recommended client behavior:

- Keep the API base URL in one config file.
- Always send `Accept: application/json`.
- Store Sanctum tokens with secure storage.
- Clear the token on `401`.
- Show a permission message on `403`.
- Use the `role` field from `/user` to choose admin or farmer screens.
- Treat planned endpoints as placeholders until implemented in Laravel.

## Current Test Users

The database seeder creates a basic admin test user:

```text
email: test@example.com
role: admin
```

Use the password configured by the user factory/default seeding flow for login testing.
