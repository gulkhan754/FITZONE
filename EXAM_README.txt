FITZONE 11 — FINAL EXAM
Start: docker compose -p fitzone up -d; cd backend; npm install; npm run setup; npm run dev.
Second terminal: cd frontend; npm install; npm run dev.
Accounts: admin@fit.kz, coach@fit.kz, client@fit.kz / Fit12345.
Admin: Абонементтерді басқару — create/edit tariff and duration. Existing purchases retain their duration and price. Сабақ кестесі — create workouts.
Client: purchase via demo payment, book a future workout, check history. For expired membership demonstration use a separate test client with an expired membership (in pgAdmin update expires only for that test client); do not modify real client data. Coach: mark attendance and enter progress. Client: open progress again to see new result. Notifications: in-app, not SMS/email.
