# AgriFlow

AgriFlow is a Laravel web/API backend for a Version 1 farmer thesis prototype.

The backend is intended to become the source of truth for:

- Login and registration
- Farmer dashboard data
- Farm management
- Crop monitoring
- Basic inventory
- Basic expenses and income
- Basic dashboard reports
- System notifications
- Admin monitoring dashboard

This phase focuses on the backend foundation plus simple admin and farmer Blade web UIs. It does not include Flutter screens, QR claiming, loans, voucher claiming, SMS, GIS weather overlays, crop insurance, PDF/Excel export, or advanced analytics.

## Tech Stack

- PHP 8.5 runtime
- Laravel 12
- Laravel Sanctum
- MySQL
- PHPUnit
- Laravel Pint

Composer currently allows PHP `^8.2`, but the local project context uses PHP 8.5.

## Current Backend Foundation

The current foundation includes:

- Simple role support using `roles` plus `users.role_id`
- Roles seeded as `admin` and `farmer`
- Farmer profile structure
- Farm structure
- Crop catalog and crop record structure
- Inventory item structure
- Expense and income structure
- System notification structure using `system_notifications`
- Minimal Sanctum auth endpoints for register, login, and logout
- Farmer profile and farm management API endpoints
- Public crop catalog and farmer crop record API endpoints
- Farmer inventory item API endpoints
- Farmer expense and income API endpoints
- Farmer dashboard summary API endpoint
- Farmer system notification API endpoints
- Admin monitoring dashboard API endpoint
- Admin read-only monitoring list and detail API endpoints
- Admin notification management API endpoints
- Admin Blade web UI for login, dashboard, monitoring pages, notification creation, and full CRUD pages
- Farmer Blade web UI for login, registration, dashboard, profile, farms, crop records, inventory, expenses, incomes, and notifications
- Sanctum-protected API route grouping
- Role middleware alias: `role`
- Admin web middleware alias: `admin.web`
- Farmer web middleware alias: `farmer.web`
- Versioned API prefix: `/api/v1`

## Main Tables

- `roles`
- `users`
- `farmer_profiles`
- `farms`
- `crops`
- `crop_records`
- `inventory_items`
- `expenses`
- `incomes`
- `system_notifications`
- `personal_access_tokens`

## Setup

Install PHP dependencies:

```bash
composer install
```

Copy the environment file if needed:

```bash
cp .env.example .env
```

Generate the app key if needed:

```bash
php artisan key:generate
```

Install frontend dependencies only when working on frontend assets:

```bash
npm install
```

## MySQL Configuration

Use MySQL for local development.

Important: avoid dots in the database name. A database name like `agriflow_v0.1` can cause MySQL/Laravel migration issues because it may be interpreted as multiple identifiers during `migrate:fresh`.

Recommended:

```env
DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=agriflow_v0_1
DB_USERNAME=root
DB_PASSWORD=
```

Set your real local password in `.env`. Do not commit `.env`.

## Database Commands

Run a fresh migration with seeders:

```bash
php artisan migrate:fresh --seed
```

The seeders create:

- `admin` role
- `farmer` role
- Starter crop list
- Admin test account: `admin@example.com` / `password`
- Farmer test account: `farmer@example.com` / `password`
- A farmer profile for the seeded farmer account

These credentials are intended for local thesis-prototype testing only.

## Admin Web UI

The first admin web interface uses standard Laravel Blade views and session authentication. It does not use React, Vue, Inertia, Livewire, or Laravel UI.

Root route behavior:

- `GET /` redirects guests to `/admin/login`.
- `GET /` redirects logged-in admin users to `/admin/dashboard`.
- `GET /` redirects logged-in farmer users to `/farmer/dashboard`.
- The default Laravel welcome page is no longer used for `/`.

Admin web routes:

- `GET /`
- `GET /admin/login`
- `POST /admin/login`
- `POST /admin/logout`
- `GET /admin`
- `GET /admin/dashboard`
- `GET /admin/farmers`
- `GET /admin/farmers/create`
- `POST /admin/farmers`
- `GET /admin/farmers/{farmerProfile}/edit`
- `PUT /admin/farmers/{farmerProfile}`
- `DELETE /admin/farmers/{farmerProfile}`
- `GET /admin/farmers/{farmerProfile}`
- `GET /admin/farms`
- `GET /admin/farms/create`
- `POST /admin/farms`
- `GET /admin/farms/{farm}/edit`
- `PUT /admin/farms/{farm}`
- `DELETE /admin/farms/{farm}`
- `GET /admin/farms/{farm}`
- `GET /admin/crop-records`
- `GET /admin/crop-records/create`
- `POST /admin/crop-records`
- `GET /admin/crop-records/{cropRecord}/edit`
- `PUT /admin/crop-records/{cropRecord}`
- `DELETE /admin/crop-records/{cropRecord}`
- `GET /admin/crop-records/{cropRecord}`
- `GET /admin/crops`
- `GET /admin/crops/create`
- `POST /admin/crops`
- `GET /admin/crops/{crop}/edit`
- `PUT /admin/crops/{crop}`
- `DELETE /admin/crops/{crop}`
- `GET /admin/inventory-items`
- `GET /admin/inventory-items/create`
- `POST /admin/inventory-items`
- `GET /admin/inventory-items/{inventoryItem}/edit`
- `PUT /admin/inventory-items/{inventoryItem}`
- `DELETE /admin/inventory-items/{inventoryItem}`
- `GET /admin/inventory-items/{inventoryItem}`
- `GET /admin/expenses`
- `GET /admin/expenses/create`
- `POST /admin/expenses`
- `GET /admin/expenses/{expense}/edit`
- `PUT /admin/expenses/{expense}`
- `DELETE /admin/expenses/{expense}`
- `GET /admin/expenses/{expense}`
- `GET /admin/incomes`
- `GET /admin/incomes/create`
- `POST /admin/incomes`
- `GET /admin/incomes/{income}/edit`
- `PUT /admin/incomes/{income}`
- `DELETE /admin/incomes/{income}`
- `GET /admin/incomes/{income}`
- `GET /admin/notifications`
- `GET /admin/notifications/{systemNotification}`
- `GET /admin/notifications/create`
- `POST /admin/notifications`

Admin web authentication notes:

- Unauthenticated admin pages redirect to `/admin/login`.
- Only users with the `admin` role can access the admin web UI.
- Authenticated farmer users receive a `403` response for admin web pages.
- Use the seeded admin account or any user assigned the `admin` role for local testing.
- Admin-created farmers create both a user account and related farmer profile.
- Delete actions use normal deletes and browser confirmation prompts.

## Farmer Web UI

The first farmer web interface uses standard Laravel Blade views and session authentication. It is separate from the Flutter-facing API and does not use React, Vue, Inertia, Livewire, or Laravel UI.

Farmer web routes:

- `GET /farmer/login`
- `POST /farmer/login`
- `GET /farmer/register`
- `POST /farmer/register`
- `POST /farmer/logout`
- `GET /farmer`
- `GET /farmer/dashboard`
- `GET /farmer/profile`
- `GET /farmer/profile/edit`
- `PUT /farmer/profile`
- `GET /farmer/farms`
- `GET /farmer/farms/create`
- `POST /farmer/farms`
- `GET /farmer/farms/{farm}`
- `GET /farmer/farms/{farm}/edit`
- `PUT /farmer/farms/{farm}`
- `DELETE /farmer/farms/{farm}`
- `GET /farmer/crop-records`
- `GET /farmer/crop-records/create`
- `POST /farmer/crop-records`
- `GET /farmer/crop-records/{cropRecord}`
- `GET /farmer/crop-records/{cropRecord}/edit`
- `PUT /farmer/crop-records/{cropRecord}`
- `DELETE /farmer/crop-records/{cropRecord}`
- `GET /farmer/inventory-items`
- `GET /farmer/inventory-items/create`
- `POST /farmer/inventory-items`
- `GET /farmer/inventory-items/{inventoryItem}`
- `GET /farmer/inventory-items/{inventoryItem}/edit`
- `PUT /farmer/inventory-items/{inventoryItem}`
- `DELETE /farmer/inventory-items/{inventoryItem}`
- `GET /farmer/expenses`
- `GET /farmer/expenses/create`
- `POST /farmer/expenses`
- `GET /farmer/expenses/{expense}`
- `GET /farmer/expenses/{expense}/edit`
- `PUT /farmer/expenses/{expense}`
- `DELETE /farmer/expenses/{expense}`
- `GET /farmer/incomes`
- `GET /farmer/incomes/create`
- `POST /farmer/incomes`
- `GET /farmer/incomes/{income}`
- `GET /farmer/incomes/{income}/edit`
- `PUT /farmer/incomes/{income}`
- `DELETE /farmer/incomes/{income}`
- `GET /farmer/notifications`
- `GET /farmer/notifications/{systemNotification}`
- `PATCH /farmer/notifications/{systemNotification}/read`
- `PATCH /farmer/notifications/read-all`

Farmer web authentication notes:

- Unauthenticated farmer pages redirect to `/farmer/login`.
- Only users with the `farmer` role can access the farmer web UI.
- Authenticated admin users receive a `403` response for farmer web pages.
- Farmer web registration creates both a user account and related farmer profile.
- Farmer pages only show and modify records owned by the authenticated farmer.
- Farmers can view and mark their own notifications as read, but cannot create notifications.

## API Routes

Flutter-facing API notes are documented in [docs/api/FLUTTER_API_REFERENCE.md](docs/api/FLUTTER_API_REFERENCE.md).

List routes:

```bash
php artisan route:list
```

Current foundation routes:

- `GET /api/v1/status`
- `POST /api/v1/auth/register`
- `POST /api/v1/auth/login`
- `POST /api/v1/auth/logout`
- `GET /api/v1/crops`
- `GET /api/v1/user`
- `GET /api/v1/admin/status`
- `GET /api/v1/admin/dashboard`
- `GET /api/v1/admin/farmers`
- `GET /api/v1/admin/farmers/{farmerProfile}`
- `GET /api/v1/admin/farms`
- `GET /api/v1/admin/farms/{farm}`
- `GET /api/v1/admin/crop-records`
- `GET /api/v1/admin/crop-records/{cropRecord}`
- `GET /api/v1/admin/inventory-items`
- `GET /api/v1/admin/inventory-items/{inventoryItem}`
- `GET /api/v1/admin/expenses`
- `GET /api/v1/admin/expenses/{expense}`
- `GET /api/v1/admin/incomes`
- `GET /api/v1/admin/incomes/{income}`
- `GET /api/v1/admin/notifications`
- `POST /api/v1/admin/notifications`
- `GET /api/v1/admin/notifications/{systemNotification}`
- `PATCH /api/v1/admin/notifications/{systemNotification}`
- `DELETE /api/v1/admin/notifications/{systemNotification}`
- `GET /api/v1/farmer/status`
- `GET /api/v1/farmer/dashboard`
- `GET /api/v1/farmer/profile`
- `PUT /api/v1/farmer/profile`
- `GET /api/v1/farmer/farms`
- `POST /api/v1/farmer/farms`
- `GET /api/v1/farmer/farms/{farm}`
- `PUT /api/v1/farmer/farms/{farm}`
- `DELETE /api/v1/farmer/farms/{farm}`
- `GET /api/v1/farmer/crop-records`
- `POST /api/v1/farmer/crop-records`
- `GET /api/v1/farmer/crop-records/{cropRecord}`
- `PUT /api/v1/farmer/crop-records/{cropRecord}`
- `DELETE /api/v1/farmer/crop-records/{cropRecord}`
- `GET /api/v1/farmer/inventory-items`
- `POST /api/v1/farmer/inventory-items`
- `GET /api/v1/farmer/inventory-items/{inventoryItem}`
- `PUT /api/v1/farmer/inventory-items/{inventoryItem}`
- `DELETE /api/v1/farmer/inventory-items/{inventoryItem}`
- `GET /api/v1/farmer/expenses`
- `POST /api/v1/farmer/expenses`
- `GET /api/v1/farmer/expenses/{expense}`
- `PUT /api/v1/farmer/expenses/{expense}`
- `DELETE /api/v1/farmer/expenses/{expense}`
- `GET /api/v1/farmer/incomes`
- `POST /api/v1/farmer/incomes`
- `GET /api/v1/farmer/incomes/{income}`
- `PUT /api/v1/farmer/incomes/{income}`
- `DELETE /api/v1/farmer/incomes/{income}`
- `GET /api/v1/farmer/notifications`
- `GET /api/v1/farmer/notifications/{systemNotification}`
- `PATCH /api/v1/farmer/notifications/{systemNotification}/read`
- `PATCH /api/v1/farmer/notifications/read-all`

Protected routes use Sanctum:

```php
auth:sanctum
```

Role-specific routes use:

```php
role:admin
role:farmer
```

## Testing

Run the test suite:

```bash
php artisan test
```

Current focused tests cover:

- Protected API access requires authentication
- Admin route rejects farmer users
- Farmer route rejects admin users
- User role helper methods
- Farmer profile and farm ownership API behavior
- Public crop catalog and farmer crop record ownership API behavior
- Farmer inventory ownership and low-stock API behavior
- Farmer expense and income ownership API behavior
- Farmer dashboard summary API behavior
- Farmer notification ownership and read-state API behavior
- Admin dashboard summary API behavior
- Admin monitoring list, detail, pagination, filter, and role access behavior
- Admin notification management API behavior
- Admin web login, access control, monitoring pages, notification creation, and logout behavior
- Root route redirect behavior and default welcome-page regression coverage
- Admin web CRUD access control, create/edit pages, validation, and create/update/delete behavior
- Farmer web login, registration validation, logout, role access, and root redirect behavior
- Farmer web dashboard and profile rendering/update behavior
- Farmer web farm, crop record, inventory, expense, and income CRUD behavior
- Farmer web list scoping and cross-farmer view/update/delete protection
- Farmer web notification listing, ownership, single-read, and mark-all-read behavior
- Default admin/farmer test account seeding, roles, password validity, profile creation, and idempotency

## Formatting

Format changed PHP files:

```bash
vendor/bin/pint --dirty --format agent
```

## Development Notes

Keep Version 1 simple and thesis-prototype friendly.

Reports should be computed from existing records for now:

- farms
- crop records
- inventory items
- expenses
- incomes

Do not add a `reports` table yet.

The farmer-facing Blade pages are implemented and covered by focused feature tests. A later phase can begin Flutter/mobile integration against the existing versioned API.
