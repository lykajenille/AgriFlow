# AgriFlow Update Guide for AI Coding Agents

**Project:** AgriFlow  
**Type:** Student thesis prototype + freelance side project  
**Frontend:** Flutter  
**Backend:** Vanilla PHP API + MySQL  
**Current deployed API/domain:** `https://agriflow.ginxproduction.com/`  
**Main Flutter folder:** `AgriFlow/`  
**Backend folder:** `AgriFlow/Agriflow-API/`  
**Purpose of this guide:** Give coding agents such as Codex, GitHub Copilot, Claude, Gemini, and similar tools a clear update flow so development stays organized, incremental, and thesis-friendly.

---

## 1. Read This First

AgriFlow started as a working prototype. Do **not** rebuild it from scratch unless explicitly requested.

The current project already has:

- Flutter authentication screens
- Farmer dashboard/navigation
- Farm management
- Crop monitoring
- Basic reports
- Admin dashboard screens
- PHP API endpoints
- MySQL-backed data
- Deployed API/domain

The new panel recommendations expand the system into a larger farm management platform with:

- Farmer dashboard improvements
- Farm management
- Crop monitoring
- Inventory management
- Expenses and income
- Task scheduler
- Reports and analytics
- Weather updates
- DA assistance
- Notifications
- Admin website/dashboard expansion
- GIS/farm map features

Because this is a student thesis prototype, implement these recommendations in **phases**. Do not add all screens, tables, and endpoints in one pass.

---

## 2. Agent Behavior Rules

When working on this project, follow these rules:

### 2.1 Preserve the existing project

- Do not replace the current Flutter app structure unless required.
- Do not migrate the backend to Laravel, Node.js, Firebase, Supabase, or another framework unless explicitly requested.
- Do not introduce complex architecture patterns unless the existing code already uses them.
- Prefer small, reviewable changes.

### 2.2 Be prototype-aware

This is not yet a full production system. Prioritize:

1. Working thesis demo
2. Clear user flow
3. Stable data flow
4. Maintainable API
5. Clean UI
6. Basic security

Do not overbuild features such as SMS notifications, QR voucher redemption, advanced GIS overlays, AI crop diagnosis, or full ERP-style inventory unless requested.

### 2.3 Do not hallucinate APIs

Before using or editing an endpoint:

1. Search the backend folder.
2. Confirm the PHP file exists.
3. Confirm request method and parameters.
4. Confirm response shape.
5. Update API docs if behavior changes.

### 2.4 Keep changes traceable

For every task, produce:

- Files changed
- What was added/updated
- New endpoints, if any
- Database changes, if any
- Manual test steps
- Known limitations

### 2.5 Do not expose secrets

Never commit or hardcode:

- Database passwords
- Hosting credentials
- cPanel credentials
- API keys
- Google service keys beyond already intended client configuration
- Private tokens

Use config files, environment variables, or clearly documented placeholders.

---

## 3. Current Repository Notes

Current source structure appears like this:

```text
AgriFlow/
├── lib/                     # Flutter app source
├── android/
├── ios/
├── assets/
├── Agriflow-API/             # PHP API backend
├── pubspec.yaml
└── README.md
```

Important backend files currently include:

```text
Agriflow-API/
├── config.php
├── db_connect.php
├── login.php
├── signup.php
├── get_dashboard_stats.php
├── get_farms.php
├── add_farm.php
├── get_crops.php
├── add_crop.php
├── get_reports.php
├── add_expense.php
├── admin_stats.php
├── admin_get_users.php
├── admin_get_farms.php
├── admin_get_crops.php
├── admin_get_reports.php
├── setup.sql
├── setup_database.php
└── fix_admin.php
```

Important Flutter files currently include:

```text
lib/
├── main.dart
├── models/
│   ├── user.dart
│   ├── farm.dart
│   └── crop.dart
├── services/
│   ├── api_services.dart
│   ├── auth_service.dart
│   └── database_service.dart
├── screens/
│   ├── splash_screen.dart
│   ├── login_screen.dart
│   ├── signup_screen.dart
│   ├── forgot_password_screen.dart
│   ├── dashboard_screen.dart
│   ├── farm_management_screen.dart
│   ├── crop_monitoring_screen.dart
│   └── reports_screen.dart
└── widgets/
    └── custom_button.dart
```

---

## 4. Recommended Project Organization

For smoother development, use one of these two options.

### Option A: Two separate repositories

Recommended if frontend and backend are deployed separately.

```text
AgriFlow-Mobile/      # Flutter app only
Agriflow-API/         # PHP backend only
```

### Option B: Monorepo

Recommended if this is submitted as one thesis project folder.

```text
AgriFlow/
├── mobile/           # Flutter app
├── api/              # PHP backend
├── docs/
│   ├── API_DOCUMENTATION.md
│   ├── DATABASE_SCHEMA.md
│   ├── DEVELOPMENT_ROADMAP.md
│   └── UPDATE_GUIDE.md
└── README.md
```

Current structure can continue temporarily, but agents should avoid creating duplicate backend folders such as:

```text
php_backend/agriflow_api/
backend/
server/
api_old/
```

Use the existing `Agriflow-API/` folder unless instructed otherwise.

---

## 5. Development Strategy

Use a sprint-based update flow.

Each sprint should follow this order:

```text
1. Review current code and database impact
2. Update or create database tables
3. Update backend API endpoints
4. Update Flutter models/services
5. Update Flutter screens
6. Add simple validation and error handling
7. Test manually
8. Update documentation
```

Do not start with UI screens only. UI must match real API/database behavior.

---

# 6. Master Roadmap

## Sprint 0: Project Cleanup and Stabilization

**Goal:** Make the current prototype safer and easier to extend.

### Tasks

- Clean repository structure.
- Confirm whether `Agriflow-API/` is a nested repo or part of the main repo.
- Remove or protect dangerous setup files from public deployment.
- Standardize API response format.
- Fix inconsistent database field names.
- Add basic session persistence in Flutter.
- Move all API calls into `ApiService`.
- Update README and API documentation.

### Priority fixes

Protect or remove these from public hosting:

```text
setup_database.php
fix_admin.php
setup.sql
```

Standard API response shape:

```json
{
  "success": true,
  "message": "Request completed successfully.",
  "data": {}
}
```

Standard API error shape:

```json
{
  "success": false,
  "message": "Readable error message.",
  "errors": {}
}
```

### Acceptance criteria

- App still logs in successfully.
- Farmer and admin routing still works.
- No duplicate backend folder is introduced.
- API calls use one base URL source.
- Public database reset files are not exposed.

---

## Sprint 1: Farmer Dashboard Update

**Goal:** Improve the home/dashboard screen based on panel recommendations without overloading the app.

### Implement first

- Welcome banner
- Farm overview
- Active crops summary
- Crop health/status summary
- Today's farm tasks preview
- Recent activities
- Notifications preview
- Quick action buttons

### Defer for later

- Monthly income and expense summary
- Harvest progress charts
- Low inventory alerts

These depend on financial, harvest, and inventory modules, so they should not be faked unless explicitly needed for demo mockups.

### Suggested Flutter screens/widgets

```text
lib/screens/dashboard_screen.dart
lib/widgets/dashboard_summary_card.dart
lib/widgets/quick_action_grid.dart
lib/widgets/recent_activity_list.dart
```

### Suggested API endpoint

```text
GET/POST get_dashboard_stats.php
```

If expanded, response should include:

```json
{
  "success": true,
  "data": {
    "farms_count": 0,
    "active_crops_count": 0,
    "tasks_today_count": 0,
    "recent_activities": [],
    "notifications": []
  }
}
```

### Acceptance criteria

- Dashboard loads without crashing.
- Empty states are shown when no farm/crop/task exists.
- Quick actions navigate to the correct screens.
- No fake hardcoded counts unless clearly marked as placeholder.

---

## Sprint 2: Farm Management Update

**Goal:** Improve farm records as the base entity of the system.

### Implement first

- Farm profile/details
- Farm information
- Farm location
- Farm size and area
- Farm activity timeline

### Defer for later

- Assigned workers

Assigned workers require role expansion and should be future enhancement unless required.

### Suggested database updates

Existing `farms` table may need fields such as:

```text
id
user_id
farm_name
location
latitude
longitude
size
size_unit
farm_type
status
created_at
updated_at
```

Optional timeline table:

```text
farm_activities
├── id
├── farm_id
├── user_id
├── activity_type
├── description
├── activity_date
├── created_at
```

### Suggested endpoints

```text
get_farms.php
get_farm_details.php
add_farm.php
update_farm.php
delete_farm.php
get_farm_activities.php
```

### Acceptance criteria

- Farmer can add a farm.
- Farmer can view farm details.
- Farm records are linked to the logged-in user.
- Farm list handles empty state.
- API validates required fields.

---

## Sprint 3: Crop Monitoring Update

**Goal:** Make crop monitoring more thesis-relevant and useful.

### Implement first

- Crop list
- Add crop
- Crop details
- Planting records
- Growth progress
- Crop status
- Harvest records
- Crop history

### Defer for later

- Pest and disease monitoring

Pest and disease monitoring can be added after crop lifecycle tracking is stable.

### Suggested database updates

```text
crops
├── id
├── farm_id
├── user_id
├── crop_name
├── crop_variety
├── planting_date
├── expected_harvest_date
├── actual_harvest_date
├── growth_stage
├── status
├── notes
├── created_at
├── updated_at
```

Optional separate records:

```text
crop_growth_records
├── id
├── crop_id
├── growth_stage
├── observation
├── record_date
├── image_path
├── created_at
```

```text
harvest_records
├── id
├── crop_id
├── farm_id
├── quantity
├── unit
├── harvest_date
├── notes
├── created_at
```

### Suggested endpoints

```text
get_crops.php
get_crop_details.php
add_crop.php
update_crop.php
delete_crop.php
add_crop_growth_record.php
get_crop_growth_records.php
add_harvest_record.php
get_harvest_records.php
```

### Acceptance criteria

- Crop belongs to a farm.
- Crop status is clear: planted, growing, ready for harvest, harvested, failed.
- Crop details show planting date and expected harvest date.
- Harvest records can be added after crop reaches harvest stage.

---

## Sprint 4: Inventory Management

**Goal:** Track farm supplies and equipment.

### Implement first

- Inventory dashboard
- Seed inventory
- Fertilizer inventory
- Pesticide inventory
- Farm equipment
- Add inventory item
- Stock in
- Stock out
- Low stock alerts
- Inventory history

### Suggested database tables

```text
inventory_items
├── id
├── user_id
├── farm_id
├── item_name
├── category
├── quantity
├── unit
├── low_stock_threshold
├── expiration_date
├── notes
├── created_at
├── updated_at
```

```text
inventory_transactions
├── id
├── inventory_item_id
├── user_id
├── transaction_type       # stock_in / stock_out / adjustment
├── quantity
├── remarks
├── transaction_date
├── created_at
```

### Suggested endpoints

```text
get_inventory.php
add_inventory_item.php
update_inventory_item.php
delete_inventory_item.php
stock_in.php
stock_out.php
get_inventory_history.php
get_low_stock_items.php
```

### Acceptance criteria

- Farmer can add inventory items.
- Farmer can increase/decrease stock.
- Low stock items are detected based on threshold.
- Inventory history records stock movements.

---

## Sprint 5: Expenses and Income

**Goal:** Support financial tracking for the thesis value proposition.

### Implement first

- Expense dashboard
- Add expense
- Expense categories
- Income recording
- Sales transactions
- Financial summary
- Expense history

### Suggested database tables

```text
expenses
├── id
├── user_id
├── farm_id
├── crop_id
├── category
├── amount
├── description
├── expense_date
├── created_at
```

```text
income_records
├── id
├── user_id
├── farm_id
├── crop_id
├── source
├── amount
├── quantity
├── unit
├── income_date
├── notes
├── created_at
```

### Suggested endpoints

```text
get_expenses.php
add_expense.php
update_expense.php
delete_expense.php
get_income.php
add_income.php
update_income.php
delete_income.php
get_financial_summary.php
```

### Acceptance criteria

- Farmer can record expenses.
- Farmer can record income/sales.
- Financial summary shows total income, total expenses, and estimated profit/loss.
- Records can be filtered by farm and crop.

---

## Sprint 6: Task Scheduler and Notifications

**Goal:** Add planning and reminders.

### Implement first

- Today's tasks
- Upcoming tasks
- Add task
- Edit task
- Completed tasks
- Basic calendar view
- In-app task reminders

### Suggested database tables

```text
farm_tasks
├── id
├── user_id
├── farm_id
├── crop_id
├── title
├── description
├── task_type
├── due_date
├── status              # pending / completed / cancelled
├── priority            # low / medium / high
├── created_at
├── updated_at
```

```text
notifications
├── id
├── user_id
├── title
├── message
├── type                # task / weather / inventory / harvest / system / da
├── reference_id
├── is_read
├── created_at
```

### Suggested endpoints

```text
get_tasks.php
add_task.php
update_task.php
complete_task.php
delete_task.php
get_notifications.php
mark_notification_read.php
```

### Acceptance criteria

- Farmer can create and complete tasks.
- Dashboard can show today's task count.
- Notifications screen can list unread/read notifications.
- No push/SMS requirement yet unless explicitly requested.

---

## Sprint 7: Reports and Analytics

**Goal:** Turn collected data into useful thesis outputs.

### Implement first

- Farm performance dashboard
- Crop yield report
- Expense report
- Income report
- Profit and loss report
- Inventory report
- Harvest report
- Basic charts and graphs

### Defer for later

- Export PDF
- Export Excel
- Print reports

### Suggested endpoints

```text
get_farm_performance_report.php
get_crop_yield_report.php
get_expense_report.php
get_income_report.php
get_profit_loss_report.php
get_inventory_report.php
get_harvest_report.php
```

### Acceptance criteria

- Reports are generated from real database records.
- Charts handle empty data gracefully.
- Reports can be filtered by farm, crop, and date range.

---

## Sprint 8: Weather Updates

**Goal:** Add decision-support weather information.

### Implement first

- Current temperature
- Weather condition
- Humidity
- Wind speed
- Rainfall probability
- UV index
- 7-day forecast
- Weather alerts

### Add later

- Hourly forecast
- Expected rainfall
- Temperature trend
- Rainfall history
- Temperature history
- Climate trends

### Smart recommendations should be simple first

Possible basic recommendation types:

- Best planting day
- Irrigation recommendation
- Fertilizer application recommendation
- Harvest recommendation
- Pest risk advisory

Do not claim scientific certainty. Present these as **smart farming recommendations** or **decision-support suggestions**.

### Suggested endpoints

```text
get_weather_current.php
get_weather_forecast.php
get_weather_alerts.php
get_farming_recommendations.php
```

### Acceptance criteria

- Weather screen works even if external API fails.
- Show fallback/error message instead of crashing.
- Recommendations are rule-based and explainable.

---

## Sprint 9: DA Assistance Module

**Goal:** Add government assistance tracking without overbuilding voucher redemption.

### Implement first

- Available assistance
- Seed distribution records
- Fertilizer distribution records
- DA/MAO announcements
- Claim status
- Assistance history

### Defer for later

- QR code claim system
- Full voucher redemption workflow
- Download receipt
- Agricultural loan processing
- Crop insurance processing

### Suggested database tables

```text
da_programs
├── id
├── title
├── description
├── program_type
├── eligibility
├── start_date
├── end_date
├── status
├── created_at
```

```text
assistance_claims
├── id
├── user_id
├── program_id
├── assistance_type
├── quantity
├── unit
├── claim_status
├── claim_date
├── releasing_officer
├── notes
├── created_at
```

```text
announcements
├── id
├── title
├── message
├── category
├── target_role
├── publish_date
├── expiry_date
├── created_at
```

### Suggested endpoints

```text
get_da_programs.php
get_assistance_claims.php
add_assistance_claim.php
get_announcements.php
admin_add_announcement.php
admin_add_da_program.php
admin_update_claim_status.php
```

### Acceptance criteria

- Farmer can view assistance programs and announcements.
- Farmer can view claim/assistance history.
- Admin can create announcements and DA assistance records.
- No QR redemption unless required.

---

## Sprint 10: Admin Dashboard Expansion

**Goal:** Let admin monitor and manage the system based on farmer data.

### Implement in this order

1. Admin dashboard widgets
2. User/farmer management
3. Farm monitoring
4. Crop monitoring
5. Inventory monitoring
6. Financial monitoring
7. Reports and analytics
8. Weather management
9. DA assistance management
10. Announcements
11. GIS/farm map
12. System settings

### Admin dashboard widgets

- Total registered farmers
- Total active farms
- Total crops monitored
- Total inventory items
- Total harvest records
- Total monthly income generated
- Pending supply requests
- Active weather alerts
- Available DA vouchers/programs
- Recent activities
- System notifications

### Admin user management

Implement carefully:

- View farmers
- Add farmer
- Edit farmer
- Activate/deactivate account
- Reset password

Defer until security is stable:

- Advanced permissions
- Full audit trail
- Multi-role RBAC

### Acceptance criteria

- Admin screens use real API data.
- Admin-only endpoints are protected or at least clearly marked for prototype security.
- Admin dashboard does not expose sensitive information unnecessarily.

---

## 7. Database Update Rules

When adding database changes:

1. Update `setup.sql` or database schema reference.
2. If using manual SQL migration files, place them in:

```text
Agriflow-API/migrations/
```

Suggested migration naming:

```text
YYYY_MM_DD_001_create_inventory_tables.sql
YYYY_MM_DD_002_create_task_tables.sql
YYYY_MM_DD_003_create_notifications_table.sql
```

3. Never drop real deployed data without explicit permission.
4. For prototype seed data, use clearly labeled demo records.
5. Add `created_at` and `updated_at` where useful.
6. Use consistent naming:

```text
snake_case for database fields
camelCase for Dart variables
clear JSON keys matching database fields when practical
```

---

## 8. Backend PHP Rules

The current backend is vanilla PHP. Keep it simple.

### Required practices

- Use prepared statements for SQL queries.
- Validate required inputs.
- Return consistent JSON responses.
- Use proper HTTP status codes where practical.
- Keep CORS handling consistent.
- Avoid duplicating database connection logic.

### Standard PHP endpoint pattern

```php
<?php
require_once 'db_connect.php';
header('Content-Type: application/json');

$response = [
    'success' => false,
    'message' => 'Invalid request.',
    'data' => null,
];

try {
    if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
        http_response_code(405);
        echo json_encode([
            'success' => false,
            'message' => 'Method not allowed.'
        ]);
        exit;
    }

    // Validate input here.
    // Use prepared statements here.

    echo json_encode([
        'success' => true,
        'message' => 'Request completed successfully.',
        'data' => $data ?? null,
    ]);
} catch (Exception $e) {
    http_response_code(500);
    echo json_encode([
        'success' => false,
        'message' => 'Server error.',
    ]);
}
```

### Do not do this

```php
$sql = "INSERT INTO crops (crop_name) VALUES ('$crop_name')";
```

Use prepared statements instead.

---

## 9. Flutter Rules

### Required practices

- Keep API calls in `lib/services/api_services.dart` or a clearly named service.
- Do not call HTTP directly inside multiple screen files if it can be centralized.
- Use models for structured data.
- Add loading, empty, and error states.
- Keep UI simple and mobile-friendly.
- Avoid large screens with too many responsibilities.

### Suggested screen grouping as project grows

```text
lib/screens/
├── auth/
├── farmer/
│   ├── dashboard/
│   ├── farms/
│   ├── crops/
│   ├── inventory/
│   ├── finance/
│   ├── tasks/
│   ├── reports/
│   ├── weather/
│   └── assistance/
└── admin/
    ├── dashboard/
    ├── users/
    ├── farms/
    ├── crops/
    ├── inventory/
    ├── finance/
    ├── reports/
    ├── weather/
    ├── assistance/
    └── settings/
```

Do not reorganize everything at once. Move files gradually when working on that module.

### UI state requirements

Every data screen should have:

- Loading state
- Empty state
- Error state
- Pull-to-refresh if appropriate
- Clear success/error message after form submission

---

## 10. Authentication and Roles

Current roles:

```text
admin
farmer
```

Future roles may include:

```text
agricultural_officer
staff
```

Do not add new roles unless the task requires it.

### Minimum auth improvements

- Store login session locally in Flutter.
- Route user based on saved role.
- Add logout that clears saved session.
- Backend should not trust only `user_id` from the request forever.
- Admin endpoints should be protected or documented as prototype-only.

---

## 11. Documentation Requirements

Whenever an agent adds or changes features, update docs.

Recommended docs:

```text
docs/API_DOCUMENTATION.md
docs/DATABASE_SCHEMA.md
docs/DEVELOPMENT_ROADMAP.md
docs/CHANGELOG.md
docs/UPDATE_GUIDE.md
```

If the repo does not have `docs/`, create it.

### API documentation format

For each endpoint, document:

```text
Endpoint: add_crop.php
Method: POST
Purpose: Add a crop record for a farmer's farm.
Request body:
- user_id
- farm_id
- crop_name
- planting_date
- expected_harvest_date
Response:
- success
- message
- data
Errors:
- missing required fields
- invalid farm
- database error
```

---

## 12. Testing Checklist

Before completing any task, run through this checklist.

### Flutter

```bash
flutter pub get
flutter analyze
flutter test
```

If tests are not available or fail because of old template issues, document it honestly.

Manual checks:

- App launches.
- Login works.
- Farmer dashboard loads.
- Admin dashboard loads.
- New screen handles empty data.
- New form validates required fields.
- Pull-to-refresh still works if present.

### PHP API

Test endpoints with browser, Postman, or curl.

Example:

```bash
curl -X POST https://agriflow.ginxproduction.com/login.php \
  -d "username=admin" \
  -d "password=admin123"
```

Check:

- Success response
- Error response
- Missing field behavior
- Invalid user behavior
- Database failure behavior if practical

---

## 13. Definition of Done

A task is done only when:

- Code compiles or syntax is valid.
- Feature works with real or documented API data.
- Empty/error states are handled.
- Database changes are documented.
- API changes are documented.
- No unrelated large refactor was introduced.
- No secrets were committed.
- Manual test steps are provided.

---

## 14. Recommended Agent Prompt Template

Use this prompt when asking an AI coding agent to implement a specific update:

```text
You are working on the AgriFlow thesis prototype.

Tech stack:
- Flutter mobile app in the main AgriFlow project
- Vanilla PHP + MySQL backend in Agriflow-API
- Deployed API/domain: https://agriflow.ginxproduction.com/

Before coding:
1. Read UPDATE_GUIDE.md.
2. Inspect the current relevant Flutter screens/services/models.
3. Inspect the relevant PHP endpoints and database schema.
4. Do not rebuild the app from scratch.
5. Do not introduce Laravel, Firebase, Supabase, Riverpod, Bloc, or new frameworks unless explicitly requested.

Task:
[DESCRIBE THE SPECIFIC TASK HERE]

Requirements:
- Keep changes incremental and reviewable.
- Use prepared statements in PHP.
- Keep API responses consistent.
- Update Flutter ApiService if new endpoints are added.
- Add loading, empty, and error states in Flutter.
- Update API documentation and database schema notes.

Deliverables:
- Summary of changes
- Files changed
- Database changes
- New/updated endpoints
- Manual test steps
- Known limitations
```

---

## 15. Recommended First Agent Task

Start with this task before adding new modules:

```text
Stabilize the AgriFlow prototype foundation.

1. Review the Flutter app and Agriflow-API backend.
2. Standardize all API responses to use success/message/data.
3. Move all Flutter HTTP calls into ApiService.
4. Add basic session persistence using shared_preferences.
5. Protect or remove public access to setup_database.php, setup.sql, and fix_admin.php.
6. Fix inconsistent database field names such as fullname vs full_name.
7. Update README and create docs/API_DOCUMENTATION.md and docs/DATABASE_SCHEMA.md.
8. Do not add new features yet.

After completing, provide files changed, test steps, and any remaining issues.
```

---

## 16. Feature Priority Summary

Use this priority order:

```text
1. Project cleanup and API consistency
2. Farmer dashboard
3. Farm management
4. Crop monitoring
5. Inventory management
6. Expenses and income
7. Task scheduler
8. Notifications
9. Reports and analytics
10. Weather updates
11. DA assistance
12. Admin dashboard expansion
13. GIS/farm map
14. Advanced exports, SMS, QR claims, and advanced security
```

Features at the bottom are not unimportant; they are simply more complex and should come after the core thesis prototype is stable.

---

## 17. Important Scope Reminder

The panel recommendation list is broad. Treat it as a roadmap, not a single sprint.

For thesis/demo purposes, the best target is:

```text
A stable farm management prototype where farmers can manage farms, crops, inventory, expenses, income, tasks, notifications, reports, weather, and basic DA assistance information; while admins can monitor farmers, farms, crops, reports, announcements, assistance records, and system activity.
```

Avoid disconnected screens. Every screen should connect to one of these:

- Real database table
- Real API endpoint
- Documented placeholder with a future implementation note

---

## 18. Final Instruction for Agents

When uncertain, do the smallest safe improvement and leave a clear TODO.

Do not guess.
Do not overbuild.
Do not rewrite the project.
Make the prototype cleaner, more useful, and easier to defend.
