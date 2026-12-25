# UniKart (Flutter + Serverpod)

**Live web app:** https://unikart.serverpod.space/

On-campus store-to-door delivery platform rebuilt with **Flutter** (Android first) and **Serverpod 4.2.0** (PostgreSQL + Serverpod Cloud).

![UniKart](unikart_flutter/assets/images/unikart-banner.jpeg)

## Features

### Guests (no login)
- Browse approved campus stores and products
- Search products (debounced) and filter by category
- Prompted to log in only when adding items to the cart (and returned to the same store afterwards)

### Customers
- Email + password login and registration (with email verification codes via Serverpod Cloud)
- Single-store cart with quantity limits (`1–100` and available stock)
- Checkout with predefined campus delivery locations grouped by type (Department, Classroom, Hostel, Other)
- Cash on delivery
- Order history with progress bar and automatic **10-second status refresh**

### Storekeepers
- Active orders and order history tabs (auto-refresh every 10 seconds)
- Accept or reject new orders (`placed -> accepted / rejected`), mark accepted orders as ready (`accepted -> ready`)
- Rejecting an order automatically restores all item stock inside the same database transaction
- Add new products and update price & stock for their own store only

### Delivery Staff
- View available ready pickups, active deliveries, and completed deliveries (auto-refresh every 10 seconds)
- Atomic order claiming so only one delivery person can pick up an order
- Clear pickup store, campus drop-off location, customer name, and cash to collect
- Mark assigned orders as delivered

### Admins
- Overview statistics (customers, delivery staff, approved/suspended stores, total/active/delivered orders, delivered sales)
- Create storekeeper accounts (with their approved store) and delivery accounts
- Delete unused non-admin accounts (protected against deleting admins or users with orders/stores)
- Approve, suspend, or delete stores (protected against deleting stores with order history)
- Monitor the latest 200 orders across campus
- Add and delete predefined campus delivery locations (protected against deleting locations used by orders)

---

## How Serverpod Is Used

- **Models & Migrations (`unikart_server/lib/src/models/`)**:
  - `AppUser` (`users`), `Store` (`stores`), `Product` (`products`), `Location` (`locations`), `Order` (`orders`), `OrderItem` (`order_items`)
  - Enums: `UserRole`, `StoreStatus`, `LocationType`, `OrderStatus`
  - Typed `UnikartException` for safe, user-friendly API errors
  - PostgreSQL migrations tracked in `unikart_server/migrations/`
- **Authentication (`serverpod_auth_idp_server` + `serverpod_auth_idp_flutter`)**:
  - Password-based email authentication via `EmailIdpBaseEndpoint`
  - Serverpod Cloud's built-in email service (`ServerpodCloudEmailIdpConfig`) sends verification codes in production and logs them in local development
  - Every protected endpoint verifies login, role, and ownership on the server
- **Transactions & Concurrency Safety**:
  - Order placement merges duplicate items, validates quantities (`1–100`), locks product rows with `LockMode.forUpdate` in sorted ID order, checks stock, calculates prices/totals on the server, creates order + items, and decrements stock in a single transaction
  - Order rejection locks the order and restores product stock in a single transaction
  - Delivery pickup locks the order row with `status = 'ready' AND deliveryId IS NULL` so two delivery people cannot claim the same order
- **Idempotent Seeding (`unikart_server/lib/src/seed.dart`)**:
  - Seeds 5 demo accounts, 2 approved stores, 7 products, and 7 campus locations only when the `users` table is empty
  - Reads passwords strictly from Serverpod secrets (`demoPassword` and `adminPassword`) — never hardcoded
- **Generated Type-Safe Client (`unikart_client`)**:
  - Flutter calls `client.catalog.*`, `client.order.*`, `client.store.*`, `client.delivery.*`, `client.admin.*`, and `client.authInfo.*` directly with generated types
- **Deployment**:
  - Hosted on **Serverpod Cloud** (`https://unikart.api.serverpod.space/`)

---

## Project Structure

```text
unikart/
├── unikart_server/     # Serverpod backend (models, endpoints, migrations, tests)
├── unikart_client/     # Generated Dart client used by Flutter
├── unikart_flutter/    # Flutter Android/mobile app
└── reference_web/      # Read-only original web app (gitignored)
```

---

## Demo Accounts

Passwords are stored in your local `unikart_server/config/passwords.yaml` (gitignored) and as Serverpod Cloud passwords (`demoPassword` for non-admin accounts, `adminPassword` for admin).

| Role | Email | Secret key |
|---|---|---|
| Admin | `admin@unikart.com` | `adminPassword` |
| Customer | `student@unikart.com` | `demoPassword` |
| Storekeeper (Campus Stationery) | `shop1@unikart.com` | `demoPassword` |
| Storekeeper (Print & Copy Centre) | `shop2@unikart.com` | `demoPassword` |
| Delivery | `delivery@unikart.com` | `demoPassword` |

---

## Running & Building

### Backend tests (no Docker needed)
```powershell
cd unikart_server
dart test
```
Tests run against Serverpod's embedded PostgreSQL (`config/test.yaml`).

### Run the Flutter app against Serverpod Cloud
```powershell
cd unikart_flutter
flutter run --dart-define=SERVER_URL=https://unikart.api.serverpod.space/
```

### Build the Android Release APK
```powershell
cd unikart_flutter
flutter build apk --release --dart-define=SERVER_URL=https://unikart.api.serverpod.space/
```
Output APK: `unikart_flutter/build/app/outputs/flutter-apk/app-release.apk`

### Deploy Backend Updates to Serverpod Cloud
```powershell
cd unikart_server
scloud deploy --project unikart
```

---

## Demo Walkthrough

1. Open the app as a **guest** → browse *Campus Stationery* and search/filter products.
2. Tap **Add to cart** → get prompted to log in; sign in as `student@unikart.com`.
3. Add items, open the **Cart**, choose a campus location (e.g. *CSE Department - Room 305*), and **Place order** (cash on delivery).
4. Open **My Orders** to watch live status updates every 10 seconds.
5. Sign out and sign in as `shop1@unikart.com` → **Accept** the order → **Mark as ready** (or try **Reject** on a test order to see stock restored).
6. Sign out and sign in as `delivery@unikart.com` → **Pick up** the ready order → see cash to collect → **Mark delivered**.
7. Sign out and sign in as `admin@unikart.com` → check **Overview** stats (delivered sales updated), create a storekeeper/delivery account, suspend/approve a store, or add a campus location.
