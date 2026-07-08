# AgriFlow Database Schema

Database name: `agriflow`

Schema source files:
- `Agriflow-API/setup.sql`
- `Agriflow-API/setup_database.php`

## Tables

### `users`

Stores farmer and admin accounts.

| Column | Type | Notes |
| --- | --- | --- |
| `id` | `INT AUTO_INCREMENT` | Primary key |
| `username` | `VARCHAR(50)` | Required, unique |
| `email` | `VARCHAR(100)` | Unique |
| `password` | `VARCHAR(255)` | Bcrypt hash |
| `full_name` | `VARCHAR(100)` | Display name |
| `role` | `ENUM('admin','farmer')` | Defaults to `farmer` |
| `created_at` | `TIMESTAMP` | Defaults to current timestamp |
| `updated_at` | `TIMESTAMP` | Updates automatically |

Indexes: `idx_username`, `idx_email`

### `farms`

Stores farms owned by users.

| Column | Type | Notes |
| --- | --- | --- |
| `id` | `INT AUTO_INCREMENT` | Primary key |
| `user_id` | `INT` | Required, references `users.id` |
| `farm_name` | `VARCHAR(100)` | Required |
| `location` | `VARCHAR(150)` | Optional |
| `size` | `DECIMAL(10,2)` | Optional |
| `created_at` | `TIMESTAMP` | Defaults to current timestamp |

Foreign key: `user_id` cascades on delete.

### `crops`

Stores crops linked to farms.

| Column | Type | Notes |
| --- | --- | --- |
| `id` | `INT AUTO_INCREMENT` | Primary key |
| `farm_id` | `INT` | Required, references `farms.id` |
| `crop_name` | `VARCHAR(100)` | Required |
| `planting_date` | `DATE` | Optional |
| `expected_harvest` | `DATE` | Optional |
| `status` | `VARCHAR(50)` | Example: `Growing` |
| `created_at` | `TIMESTAMP` | Defaults to current timestamp |

Foreign key: `farm_id` cascades on delete.

### `inventory`

Present in the schema but not yet implemented in the Flutter UI.

| Column | Type | Notes |
| --- | --- | --- |
| `id` | `INT AUTO_INCREMENT` | Primary key |
| `farm_id` | `INT` | Required, references `farms.id` |
| `item_name` | `VARCHAR(100)` | Optional |
| `quantity` | `INT` | Optional |
| `unit` | `VARCHAR(20)` | Optional |
| `created_at` | `TIMESTAMP` | Defaults to current timestamp |

### `expenses`

Stores farm expenses.

| Column | Type | Notes |
| --- | --- | --- |
| `id` | `INT AUTO_INCREMENT` | Primary key |
| `farm_id` | `INT` | Required, references `farms.id` |
| `description` | `VARCHAR(150)` | Optional |
| `amount` | `DECIMAL(10,2)` | Optional |
| `expense_date` | `DATE` | Optional |
| `created_at` | `TIMESTAMP` | Defaults to current timestamp |

### `harvests`

Present in the schema and used for dashboard/admin totals, but harvest screens are not implemented yet.

| Column | Type | Notes |
| --- | --- | --- |
| `id` | `INT AUTO_INCREMENT` | Primary key |
| `crop_id` | `INT` | Required, references `crops.id` |
| `quantity` | `DECIMAL(10,2)` | Optional |
| `harvest_date` | `DATE` | Optional |
| `notes` | `VARCHAR(200)` | Optional |
| `created_at` | `TIMESTAMP` | Defaults to current timestamp |

## Sprint 1 Cleanup Notes

- `setup.sql` now uses the correct `full_name` column for the demo admin insert.
- Public access to reset/setup files is blocked through `.htaccess`.
- No new feature tables were added in this sprint.
