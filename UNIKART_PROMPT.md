# Task: Rebuild UniKart with Flutter + Serverpod

## Context
- This workspace is a new Serverpod project (server, client, Flutter app).
- `reference_web/` holds my original UniKart (HTML, CSS, Bootstrap, Node, Express, SQLite). It is READ-ONLY reference. Never edit or deploy it.
- Hackathon rules: Flutter app only, Serverpod for APIs and database, backend deployed on Serverpod Cloud. Deadline is 26 Dec 2026, so a working app matters more than extra features.
- My Serverpod Cloud project is named `unikart`. A "hello" starter was deployed to it earlier.
- I am new to Flutter and Serverpod. Explain each step in simple words.

## Before coding
1. Read all of `reference_web/`: `README.md`, `db.js`, `routes/`, `middleware/`, `public/` (HTML, JS, `css/style.css`, images).
2. Check the installed Flutter and Serverpod versions and follow the docs for those versions. Do not guess APIs.
3. Show me a short plan and any questions. Wait for my OK.

## Keep the same behaviour
- Tables: users (role: customer, storekeeper, delivery, admin), stores (pending/approved), products, locations, orders, order_items. Use Serverpod models and migrations (Postgres).
- Status flow: placed -> accepted or rejected; accepted -> ready; ready -> out_for_delivery -> delivered. No other changes allowed.
- The server calculates prices and totals. The app sends only product ids and quantities.
- Quantity is 1 to 100 per item; merge duplicates. One store per cart. Only approved stores.
- Placing an order (check stock, create order and items, reduce stock) is one database transaction and must be safe when two people order at once.
- Rejecting an order returns the stock.
- Only one delivery person can claim an order.
- Every endpoint checks login, role and ownership on the server.
- Customer order status refreshes every 10 seconds.
- Seed the same demo stores, products, locations and accounts as `db.js`, only if the database is empty.
- Use Serverpod's authentication module. Never hardcode passwords or tokens; use Serverpod's password/secret config. If registration needs an email service, stop and ask me.

## UI
Match the original colours, layout, wording and banner from `reference_web/public`, adapted to a phone screen (Android first). Show loading, empty and error states.

## Build order (finish and test each phase before the next)
1. Deploy the untouched starter to Serverpod Cloud, to prove deployment works.
2. Models, migration, seed data.
3. Login, store list, products, cart, checkout, my orders.
4. Storekeeper: orders (accept, reject, ready), add and edit products.
5. Delivery: available orders, pick up, delivered.
6. Admin: stats, create storekeeper and delivery accounts, approve/suspend/delete stores, orders, locations.
7. Connect the app to the Cloud server URL, build a release APK, write a README (features, how Serverpod is used, demo steps).

## Rules
- After each phase: run code generation and migrations as needed, fix all errors, tell me how to test it, then make a git commit. Deploy to Cloud after phases 2, 3 and 7 at least.
- Ask me before deleting data, resetting the database, or anything that costs money.
- If a deploy fails because of the old starter's migrations, explain the problem and options first.
