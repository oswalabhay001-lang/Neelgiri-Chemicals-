# Neelgiri Polyplast — OneERP Mobile (UI/UX)

A Flutter UI/UX build-out of the ERP & CRM mobile app spec: login with
multiple auth methods, role-based dashboards, CRM, Sales/field force,
Warehouse, Purchase, Admin, Notifications, Reports and Settings. All
screens run against in-memory mock data (`lib/core/data/mock_data.dart`)
— there is no backend wired up yet, so every action is a visual
simulation of the real flow.

## Run it

```bash
cd mobile_app
flutter pub get
flutter run            # pick a device/simulator when prompted
```

## What's here

- `lib/core/theme` — color tokens + light/dark `ThemeData`
- `lib/core/models` — domain models (`AppRole`, `Lead`, `SalesOrder`,
  `InventoryItem`, `PurchaseOrder`, `Vendor`, ...)
- `lib/core/data/mock_data.dart` — sample records for every module
- `lib/core/state/session.dart` — current user/role, theme, auth state
- `lib/core/widgets` — shared UI building blocks (stat tiles, status
  pills, status dropdown, filter chips, upload tiles, etc.)
- `lib/features/auth` — login (password / employee ID / mobile OTP /
  mobile PIN / biometric / Google-admin), OTP verification, forgot
  password
- `lib/features/shell/main_shell.dart` — role-aware bottom navigation +
  drawer (switch role from the drawer to preview every dashboard)
- `lib/features/dashboard` — Sales / Warehouse / Purchase / Admin
  dashboards
- `lib/features/crm` — leads list + lead detail with follow-up timeline
- `lib/features/sales` — visit list/capture, order list/creation
- `lib/features/warehouse` — order queue with status updates, inventory
- `lib/features/purchase` — purchase orders, need-to-purchase, vendors
- `lib/features/admin` — user management
- `lib/features/notifications`, `lib/features/reports`,
  `lib/features/settings`

## Try the different roles

After signing in, open the drawer (hamburger icon, top-left) → **Switch
role (demo)** to jump between Super Admin, Sales Manager/Executive,
Warehouse Manager/Staff and Purchase Manager/Executive and see each
one's dashboard and bottom navigation change.

## Next steps (not in this pass)

- Wire a real backend (REST/GraphQL) and auth provider in place of
  `SessionController`'s mock login
- Replace `mock_data.dart` with live data (IndiaMART/TradeIndia
  webhooks, Google Sheets sync, warehouse/purchase APIs)
- Real GPS/camera/signature capture on the visit and dispatch screens
- Push notifications (FCM) wired to the notifications feed
