CREATE OR REPLACE VIEW "ClientOverview" AS
SELECT u.id AS "clientId", u.name AS "clientName", u.email,
 m.plan, m.price, m.expires, w.title AS workout, w.date AS "workoutDate", t.name AS trainer,
 b.attended, l.weight, l.sets, l.reps, l."bodyBefore", l."bodyAfter", l."pulseBefore", l."pulseAfter", l."liftBefore", l."setsBefore", l."repsBefore"
FROM "Users" u
LEFT JOIN LATERAL (SELECT * FROM "Memberships" m WHERE m."userId"=u.id ORDER BY m.expires DESC,m.id DESC LIMIT 1) m ON true
LEFT JOIN "Bookings" b ON b."userId"=u.id
LEFT JOIN "Workouts" w ON w.id=b."workoutId"
LEFT JOIN "Users" t ON t.id=w."trainerId"
LEFT JOIN LATERAL (SELECT * FROM "ProgressLogs" l WHERE l."userId"=u.id AND l."bookingId"=b.id ORDER BY l.date DESC LIMIT 1) l ON true
WHERE u.role='CLIENT';

CREATE OR REPLACE VIEW "BookingsDetails" AS SELECT b.id,u.name AS client,w.title AS workout,t.name AS trainer,w.date,b.attended FROM "Bookings" b JOIN "Users" u ON u.id=b."userId" JOIN "Workouts" w ON w.id=b."workoutId" JOIN "Users" t ON t.id=w."trainerId";
CREATE OR REPLACE VIEW "WorkoutsDetails" AS SELECT w.id,w.title,w.kind,w.date,w.capacity,u.name AS trainer FROM "Workouts" w JOIN "Users" u ON u.id=w."trainerId";
CREATE OR REPLACE VIEW "PaymentsDetails" AS SELECT m.id,u.name AS client,m.plan,m.price,m."paymentMethod",m."paymentRef",m.expires FROM "Memberships" m JOIN "Users" u ON u.id=m."userId";
CREATE OR REPLACE VIEW "ProgressDetails" AS SELECT l.*,u.name AS client,w.title AS workout,t.name AS trainer FROM "ProgressLogs" l JOIN "Users" u ON u.id=l."userId" LEFT JOIN "Bookings" b ON b.id=l."bookingId" LEFT JOIN "Workouts" w ON w.id=b."workoutId" LEFT JOIN "Users" t ON t.id=w."trainerId";
