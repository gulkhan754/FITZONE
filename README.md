# FITZONE 3 — емтихан жобасы
Windows / VS Code. Docker Desktop іске қосулы болсын. Бұрынғы backend/frontend терминалдарын тоқтатыңыз. Бұрынғы fitzone_fitdata томын сақтаңыз; docker compose down -v қолданбаңыз.

Жоба түбірінде: `docker compose -p fitzone up -d`.
Backend: `cd backend`, `npm install`, `npm run setup`, `npm run dev`.
Жаңа терминалда: `cd frontend`, `npm install`, `npm run dev`. http://localhost:3000.
Аккаунттар: admin@fit.kz, coach@fit.kz, client@fit.kz; пароль Fit12345 (жергілікті оқу ортасы).

Сценарий: admin → Басқару → клиенттің клуб шотын толықтыру (мысалы 50000); client → Абонемент → сатып алу → растау; шоттан сома транзакциямен алынады; жаттығуға жазылу; coach → Жазылымдар → қатысу → салмақ/тәсіл/қайталау; client → Прогресс; admin → бірыңғай есеп.
Бұл ішкі клуб шоты, нақты банк немесе Kaspi төлемі емес. Банк эквайрингі үшін келісім, API кілттері және webhook қажет. Фотолар интернеттен жүктеледі.
pgAdmin: 127.0.0.1:5440, database/user/password fitzone. Бес негізгі кесте сақталады. Query Tool: SELECT * FROM "ClientOverview"; немесе public → Views → ClientOverview → View/Edit Data. Есеп әр клиенттің соңғы мерзімді абонементін және әр жазылымның соңғы байланыстырылған нәтижесін көрсетеді; бұрынғы байланыстырылмаған прогресс жазбалары жеке ProgressLogs кестесінде сақталады.
