# AgriFlow Flutter Update Guide

This guide is for starting and updating the **Flutter farmer mobile app** based on the current AgriFlow Laravel backend/API.

Place this file in the Flutter documentation directory, for example:

```text
docs/flutter/FLUTTER_UPDATE_GUIDE.md
```

## Current Project Status

The Laravel side is now ready for Flutter farmer-side integration.

Implemented backend/API features:

- Minimal Sanctum authentication
- Farmer registration/login/logout API
- Authenticated user API
- Public crop catalog API
- Farmer profile API
- Farmer farm management API
- Farmer crop record API
- Farmer inventory API
- Farmer expense and income API
- Farmer dashboard summary API
- Farmer notification API
- Admin dashboard API
- Admin read-only monitoring API
- Admin notification management API

Implemented web features:

- Admin Blade web UI
- Admin full CRUD web pages
- Farmer Blade web UI
- Farmer login/register/dashboard/profile/farm/crop/inventory/finance/notification pages

Flutter is **not implemented yet**.

## Flutter Scope For This Phase

Build the **farmer-side mobile app only**.

The Flutter app should consume the existing `/api/v1` backend API and should focus on the farmer workflow.

### Included In Flutter Phase

- Splash / API health check
- Farmer login
- Farmer registration
- Token persistence
- Authenticated session restore
- Farmer dashboard
- Farmer profile view/update
- Farm list/create/view/update/delete
- Crop record list/create/view/update/delete
- Crop catalog dropdown
- Inventory list/create/view/update/delete
- Expense list/create/view/update/delete
- Income list/create/view/update/delete
- Notification list/detail
- Mark notification as read
- Mark all notifications as read
- Logout

### Not Included In Flutter Phase

Do not implement the following yet:

- Admin mobile app
- QR claiming
- Loans
- DA voucher/assistance claiming
- SMS notifications
- GIS weather overlay
- Crop insurance
- Advanced analytics
- PDF/Excel export
- Offline sync
- Push notifications
- Payment features

## Source Documentation

Use these backend documentation files as the source of truth:

```text
README.md
docs/api/FLUTTER_API_REFERENCE.md
docs/flutter/FLUTTER_UPDATE_GUIDE.md
```

The Flutter API reference contains endpoint details, request examples, response examples, status codes, headers, and base URL notes.

## Base URL Configuration

Create one centralized API config file.

Recommended file:

```text
lib/core/config/api_config.dart
```

Recommended base URL examples:

```dart
class ApiConfig {
  static const String local = 'http://127.0.0.1:8000/api/v1';
  static const String androidEmulator = 'http://10.0.2.2:8000/api/v1';
  static const String physicalDevice = 'http://YOUR_COMPUTER_LAN_IP:8000/api/v1';

  static const String baseUrl = androidEmulator;
}
```

Use:

- `http://10.0.2.2:8000/api/v1` for Android emulator
- `http://YOUR_COMPUTER_LAN_IP:8000/api/v1` for physical phone on the same Wi-Fi
- `http://127.0.0.1:8000/api/v1` only for desktop/local testing

## Required Headers

For public endpoints:

```http
Accept: application/json
Content-Type: application/json
```

For authenticated endpoints:

```http
Accept: application/json
Content-Type: application/json
Authorization: Bearer <access_token>
```

## Authentication Flow

### Register

Endpoint:

```http
POST /auth/register
```

Use this for farmer account creation.

After successful registration:

1. Save the returned Sanctum token securely.
2. Save basic user data if needed.
3. Navigate to the farmer dashboard.
4. Call `/user` or `/farmer/profile` to refresh local session data.

### Login

Endpoint:

```http
POST /auth/login
```

After successful login:

1. Save the returned Sanctum token securely.
2. Save user role if needed.
3. If role is `farmer`, navigate to farmer dashboard.
4. If role is `admin`, do not show admin mobile screens yet. Show a message like: "Admin mobile view is not available in this version."

### Session Restore

On app start:

1. Read saved token from secure storage.
2. If token exists, call:

```http
GET /user
```

3. If response is `200` and role is `farmer`, navigate to dashboard.
4. If response is `401`, clear token and navigate to login.
5. If role is not `farmer`, clear or reject the session for this Flutter farmer app.

### Logout

Endpoint:

```http
POST /auth/logout
```

After successful logout:

1. Clear saved token.
2. Clear cached user/profile data.
3. Navigate to login.

If logout fails due to `401`, still clear the local token.

## Recommended Flutter Package Direction

Use simple, maintainable packages.

Suggested packages:

```yaml
dependencies:
  dio: ^5.0.0
  flutter_secure_storage: ^9.0.0
  go_router: ^14.0.0
  intl: ^0.19.0
```

Optional:

```yaml
dependencies:
  provider: ^6.0.0
```

or:

```yaml
dependencies:
  flutter_riverpod: ^2.0.0
```

Use only one state management approach. Keep the thesis prototype simple.

## Recommended Folder Structure

```text
lib/
  main.dart

  core/
    config/
      api_config.dart
    network/
      api_client.dart
      api_exception.dart
    storage/
      token_storage.dart
    routing/
      app_router.dart
    widgets/
      app_scaffold.dart
      loading_view.dart
      error_view.dart
      empty_state.dart

  features/
    auth/
      data/
        auth_api.dart
        auth_repository.dart
      models/
        auth_user.dart
        auth_response.dart
      presentation/
        login_screen.dart
        register_screen.dart

    dashboard/
      data/
        dashboard_api.dart
      models/
        farmer_dashboard.dart
      presentation/
        farmer_dashboard_screen.dart

    profile/
      data/
        profile_api.dart
      models/
        farmer_profile.dart
      presentation/
        profile_screen.dart
        edit_profile_screen.dart

    farms/
      data/
        farms_api.dart
      models/
        farm.dart
      presentation/
        farm_list_screen.dart
        farm_detail_screen.dart
        farm_form_screen.dart

    crop_records/
      data/
        crop_records_api.dart
        crops_api.dart
      models/
        crop.dart
        crop_record.dart
      presentation/
        crop_record_list_screen.dart
        crop_record_detail_screen.dart
        crop_record_form_screen.dart

    inventory/
      data/
        inventory_api.dart
      models/
        inventory_item.dart
      presentation/
        inventory_list_screen.dart
        inventory_detail_screen.dart
        inventory_form_screen.dart

    finance/
      data/
        expenses_api.dart
        incomes_api.dart
      models/
        expense.dart
        income.dart
      presentation/
        expense_list_screen.dart
        expense_form_screen.dart
        income_list_screen.dart
        income_form_screen.dart

    notifications/
      data/
        notifications_api.dart
      models/
        system_notification.dart
      presentation/
        notification_list_screen.dart
        notification_detail_screen.dart
```

## API Client Requirements

Create a reusable API client.

Recommended responsibilities:

- Add base URL
- Add JSON headers
- Attach bearer token when available
- Convert validation errors to friendly messages
- Handle `401`, `403`, `404`, `422`, and `500`
- Clear token on `401`
- Avoid duplicating request logic in every feature

Suggested client behavior:

```text
GET/POST/PUT/PATCH/DELETE
↓
Attach Accept and Content-Type
↓
Attach Authorization if token exists
↓
Parse response.data["data"]
↓
Throw typed error if response is not successful
```

## Response Handling Rules

Most protected endpoints return:

```json
{
  "data": {}
}
```

List endpoints usually return:

```json
{
  "data": []
}
```

Laravel validation errors usually return:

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

Flutter should:

- Display `errors.field[0]` beside the matching form field when possible.
- Display `message` as a fallback snackbar/dialog.
- Avoid crashing when optional values are `null`.

## Farmer App Navigation

Recommended bottom navigation or drawer items:

```text
Dashboard
Farms
Crop Records
Inventory
Finance
Notifications
Profile
```

Finance can contain two tabs:

```text
Expenses
Incomes
```

## Feature Implementation Order

Follow this order to avoid confusion:

### Phase 1: Flutter Foundation

- Create Flutter project or inspect existing project
- Add API config
- Add API client
- Add token storage
- Add app routing
- Add loading/error/empty state widgets
- Add basic theme
- Add health check call to `/status`

### Phase 2: Authentication

- Login screen
- Register screen
- Session restore
- Logout
- `/user` role check
- Token persistence

### Phase 3: Dashboard

- Fetch `GET /farmer/dashboard`
- Display summary cards
- Display recent crop records
- Display low-stock items
- Display upcoming harvests
- Display recent expenses and incomes
- Handle empty dashboard data

### Phase 4: Profile

- Fetch `GET /farmer/profile`
- Update `PUT /farmer/profile`
- Show validation errors
- Keep profile data refreshable

### Phase 5: Farms

- List farms
- View farm detail
- Create farm
- Edit farm
- Delete farm
- Validate required fields
- Support latitude/longitude as optional fields for now

### Phase 6: Crop Records

- Load public crop catalog from `GET /crops`
- List crop records
- View crop record detail
- Create crop record
- Edit crop record
- Delete crop record
- Use farm dropdown and crop dropdown

### Phase 7: Inventory

- List inventory items
- View item detail
- Create item
- Edit item
- Delete item
- Highlight low stock items using `is_low_stock`

### Phase 8: Finance

- Expense list/create/edit/delete
- Income list/create/edit/delete
- Use farm dropdown where needed
- Use crop record dropdown where needed
- Show totals from dashboard rather than recalculating in the client

### Phase 9: Notifications

- List notifications
- Unread badge
- View notification detail
- Mark one notification as read
- Mark all notifications as read

### Phase 10: Polish And QA

- Loading states
- Error states
- Empty states
- Pull-to-refresh on lists
- Form validation feedback
- Basic responsive checks
- Manual test on Android emulator and physical device

## Endpoint Checklist

### Public

```http
GET /status
POST /auth/register
POST /auth/login
GET /crops
```

### Protected Common

```http
GET /user
POST /auth/logout
```

### Farmer

```http
GET /farmer/status
GET /farmer/dashboard
GET /farmer/profile
PUT /farmer/profile
GET /farmer/farms
POST /farmer/farms
GET /farmer/farms/{farm}
PUT /farmer/farms/{farm}
DELETE /farmer/farms/{farm}
GET /farmer/crop-records
POST /farmer/crop-records
GET /farmer/crop-records/{cropRecord}
PUT /farmer/crop-records/{cropRecord}
DELETE /farmer/crop-records/{cropRecord}
GET /farmer/inventory-items
POST /farmer/inventory-items
GET /farmer/inventory-items/{inventoryItem}
PUT /farmer/inventory-items/{inventoryItem}
DELETE /farmer/inventory-items/{inventoryItem}
GET /farmer/expenses
POST /farmer/expenses
GET /farmer/expenses/{expense}
PUT /farmer/expenses/{expense}
DELETE /farmer/expenses/{expense}
GET /farmer/incomes
POST /farmer/incomes
GET /farmer/incomes/{income}
PUT /farmer/incomes/{income}
DELETE /farmer/incomes/{income}
GET /farmer/notifications
GET /farmer/notifications/{systemNotification}
PATCH /farmer/notifications/{systemNotification}/read
PATCH /farmer/notifications/read-all
```

## Models To Create In Flutter

Recommended model files:

```text
auth_user.dart
auth_response.dart
farmer_profile.dart
farm.dart
crop.dart
crop_record.dart
inventory_item.dart
expense.dart
income.dart
system_notification.dart
farmer_dashboard.dart
api_validation_error.dart
```

Model notes:

- IDs are integers.
- Money fields may arrive as strings, for example `"1250.50"`.
- Decimal quantity fields may arrive as strings, for example `"10.00"`.
- Latitude and longitude may arrive as strings or null.
- Dates are strings in `YYYY-MM-DD` format.
- Timestamps are ISO strings.
- `data` fields in notifications may be JSON objects.

## Form Field Guidelines

### Farm Form

Fields:

- farm_name
- farm_type
- location_description
- barangay
- municipality
- province
- total_area
- area_unit
- latitude
- longitude
- ownership_type
- status

### Crop Record Form

Fields:

- farm_id
- crop_id
- planting_date
- expected_harvest_date
- actual_harvest_date
- status
- area_planted
- notes

### Inventory Form

Fields:

- farm_id optional
- item_name
- category
- quantity
- unit
- low_stock_threshold
- expiration_date
- notes
- status

### Expense Form

Fields:

- farm_id optional
- crop_record_id optional
- category
- amount
- expense_date
- notes

### Income Form

Fields:

- farm_id optional
- crop_record_id optional
- source
- category optional
- amount
- income_date
- notes

## Suggested Dropdown Values

### Crop Status

```text
planted
growing
ready_for_harvest
harvested
failed
```

### Inventory Category

```text
seeds
fertilizer
pesticide
tools
equipment
harvested_goods
other
```

### Inventory Status

```text
available
low_stock
out_of_stock
expired
```

### Expense Category

```text
seeds
fertilizer
pesticide
labor
equipment
transportation
irrigation
maintenance
other
```

### Income Source / Category

```text
crop_sale
subsidy
service
other
```

## UI/UX Notes

Keep the app simple and farmer-friendly.

Recommended style:

- Large readable text
- Clear labels
- Simple cards
- Minimal technical wording
- Friendly empty states
- Clear action buttons
- Avoid crowded screens
- Avoid overusing charts for Version 1

Suggested wording examples:

```text
My Farms
Crop Records
Inventory
Expenses
Income
Notifications
Low Stock
Ready for Harvest
Net Income
```

Avoid too much admin or database wording in farmer screens.

## Error Handling Guide

### 401 Unauthorized

Action:

- Clear local token.
- Redirect to login.
- Show: `Session expired. Please log in again.`

### 403 Forbidden

Action:

- Show permission message.
- Do not retry automatically.

Message:

```text
You do not have permission to access this feature.
```

### 404 Not Found

Action:

- Show not found state.
- Offer back navigation.

Message:

```text
Record not found.
```

### 422 Validation Error

Action:

- Show field-level errors when possible.
- Show fallback message when field mapping is not available.

### 500 Server Error

Action:

- Show generic error.
- Keep retry button.

Message:

```text
Something went wrong. Please try again.
```

## Testing Checklist

Manual test checklist:

- App opens without token
- Login works
- Registration works
- Token is saved
- Session restores after app restart
- Logout clears token
- Dashboard loads
- Profile loads and updates
- Farm CRUD works
- Crop record CRUD works
- Inventory CRUD works
- Expense CRUD works
- Income CRUD works
- Notifications load
- Mark notification read works
- Mark all notifications read works
- Pull-to-refresh works on list screens
- 401 clears token and redirects to login
- 403 shows permission message
- Validation errors show on forms
- Empty states display correctly
- Physical device can connect to backend LAN IP

## Recommended First Flutter Agent Prompt

Use this when starting Flutter implementation:

```text
You are working on the AgriFlow Flutter farmer mobile app.

Read first:
- docs/api/FLUTTER_API_REFERENCE.md
- docs/flutter/FLUTTER_UPDATE_GUIDE.md

Goal:
Create the Flutter farmer mobile app foundation and authentication flow.

Scope for this phase:
- API config
- API client
- token secure storage
- routing
- reusable loading/error/empty widgets
- splash/session restore
- login
- registration
- logout
- authenticated user restore using GET /user
- farmer-only access handling

Do not implement admin mobile screens.
Do not implement QR claiming, loans, vouchers, SMS, GIS overlay, crop insurance, PDF/Excel export, advanced analytics, or push notifications.

Use the backend API base URL from the Flutter update guide.
Use Laravel Sanctum bearer token authentication.
Store the token securely.
Clear token on 401.
Show 403 permission messages clearly.
Keep UI simple and farmer-friendly.

After implementation, provide:
1. files created/changed
2. packages added
3. screens implemented
4. API client behavior
5. commands to run
6. known issues
7. next recommended Flutter phase
```

## Recommended Next Flutter Phases

After the foundation/auth phase:

1. Farmer dashboard
2. Profile management
3. Farms
4. Crop records plus crop catalog
5. Inventory
6. Expenses and incomes
7. Notifications
8. Polish and QA
