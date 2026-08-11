# Fii Activ

Sistem full-stack pentru facultate: e-shop de articole sportive bazat pe recomandari. Utilizatorul completeaza profilul si chestionarul, iar PostgreSQL calculeaza recomandarile de sporturi si pachetele de echipamente potrivite.

## Tehnologii

- Backend: Java 21, Spring Boot 4.x, Maven, Spring Web MVC, Spring JDBC, Validation, PostgreSQL Driver.
- Acces date: SQL explicit, JdbcTemplate, NamedParameterJdbcTemplate, RowMapper.
- Baza de date: PostgreSQL, PL/pgSQL, functii/proceduri, triggere, views/functii pentru rapoarte.
- Frontend: React, TypeScript, Vite, Axios, React Router, TanStack Query, React Hook Form, Zod, Recharts, lucide-react.

Nu se folosesc JPA, Hibernate, Spring Data JPA, Spring Data JDBC, Spring Data REST sau ORM.

## Structura

```text
backend/   Aplicatia Spring Boot
frontend/  Aplicatia React + TypeScript + Vite
database/  Scripturi SQL rulate manual in PostgreSQL
```

## Database Setup

1. Creeaza baza de date PostgreSQL:

```sql
CREATE DATABASE sportshop;
```

2. Conecteaza-te la baza de date:

```powershell
psql -U postgres -d sportshop
```

3. Ruleaza scripturile in aceasta ordine:

```text
database/01_create_tables.sql
database/02_seed_data.sql
database/03_functions_recommendations.sql
database/04_functions_equipment.sql
database/05_triggers.sql
database/06_reports.sql
database/07_demo_calls.sql
```

Exemplu cu `psql` din radacina proiectului:

```powershell
psql -U postgres -d sportshop -f database/01_create_tables.sql
psql -U postgres -d sportshop -f database/02_seed_data.sql
psql -U postgres -d sportshop -f database/03_functions_recommendations.sql
psql -U postgres -d sportshop -f database/04_functions_equipment.sql
psql -U postgres -d sportshop -f database/05_triggers.sql
psql -U postgres -d sportshop -f database/06_reports.sql
psql -U postgres -d sportshop -f database/07_demo_calls.sql
```

Ce face fiecare script:

- `01_create_tables.sql`: creeaza cele 21 de tabele, relatiile, constrangerile, comentariile si indecsii.
- `02_seed_data.sql`: insereaza utilizatori, profiluri, chestionare complete, intrebari, raspunsuri, sporturi, produse, stocuri, reguli de echipament si cateva date istorice pentru rapoarte.
- `03_functions_recommendations.sql`: implementeaza algoritmul de nivel si recomandari sportive.
- `04_functions_equipment.sql`: genereaza pachete de echipament si comenzi din pachete.
- `05_triggers.sql`: activeaza automatizari pentru stoc si audit preturi.
- `06_reports.sql`: creeaza views pentru rapoartele admin.
- `07_demo_calls.sql`: ruleaza un flux demonstrativ complet.

Functii PL/pgSQL principale:

- `determine_user_level(p_questionnaire_id INT)`: calculeaza `BEGINNER`, `INTERMEDIATE` sau `ADVANCED` din raspunsuri.
- `calculate_sport_score(p_questionnaire_id INT, p_sport_id INT)`: calculeaza scorul compatibilitatii sportului cu profilul.
- `generate_sport_recommendations(p_questionnaire_id INT)`: genereaza top 5 recomandari pentru un chestionar.
- `generate_equipment_package(p_user_id INT, p_questionnaire_id INT, p_sport_id INT)`: genereaza pachetul din reguli, nivel, buget si stoc.
- `place_order_from_package(p_user_id INT, p_package_id INT)`: verifica stocul si creeaza comanda.

Triggere:

- `before_inventory_update_set_updated_at`: seteaza automat `inventory.updated_at`.
- `after_inventory_update_low_stock_alert`: creeaza o alerta cand stocul scade sub minim.
- `after_product_price_update_audit`: auditeaza schimbarile de pret.

Views pentru rapoarte:

- `v_top_recommended_sports`
- `v_revenue_by_sport`
- `v_user_level_distribution`
- `v_low_stock_products`
- `v_budget_vs_order_value`
- `v_recommendation_to_order_conversion`

Demo calls utile:

- `SELECT generate_sport_recommendations(...)`
- `SELECT generate_equipment_package(...)`
- `SELECT place_order_from_package(...)`
- update pe `inventory` pentru alerta de stoc
- update pe `product.price` pentru audit de pret

## Configurare backend

Fisierul activ este `backend/src/main/resources/application.properties`. Valorile pot fi suprascrise prin variabile de mediu:

```powershell
$env:DB_URL="jdbc:postgresql://localhost:5432/sport_shop"
$env:DB_USERNAME="postgres"
$env:DB_PASSWORD="parola_ta"
```

Exista si `backend/src/main/resources/application-example.properties`, fara parola reala.

Pornire si verificare:

```powershell
cd backend
.\mvnw.cmd clean test
.\mvnw.cmd spring-boot:run
```

Daca wrapper-ul Maven nu functioneaza:

```powershell
cd backend
mvn clean test
mvn spring-boot:run
```

## Configurare frontend

Pornire si verificare:

```powershell
cd frontend
npm install
npm run build
npm run dev
```

Aplicatia Vite foloseste proxy pentru `/api` catre `http://localhost:8081`.

## Frontend Setup

Frontend-ul foloseste React, TypeScript, Vite, Axios, React Router, TanStack Query, React Hook Form/Zod disponibile pentru formulare si Recharts pentru rapoarte. Interfata consuma endpointurile reale ale backend-ului Spring Boot; nu foloseste date mock pentru fluxurile principale.

Instalare dependente:

```powershell
cd frontend
npm install
```

Configurare `.env`:

```powershell
Copy-Item .env.example .env
```

Valoarea implicita:

```env
VITE_API_BASE_URL=http://localhost:8081/api
```

Pornire frontend:

```powershell
cd frontend
npm run dev
```

URL frontend: `http://localhost:5173`

Build de productie:

```powershell
cd frontend
npm run build
```

Flow recomandat pentru demo:

1. Porneste PostgreSQL si ruleaza scripturile din `database/` in ordine.
2. Porneste backend-ul pe `http://localhost:8081`.
3. Porneste frontend-ul pe `http://localhost:5173`.
4. Creeaza cont sau intra cu un cont creat prin API.
5. Completeaza profilul.
6. Completeaza chestionarul; frontend-ul creeaza chestionarul si cere generarea recomandarilor.
7. Alege un sport recomandat si genereaza pachetul.
8. Plaseaza comanda din pachet.
9. Verifica admin produse, admin stocuri si admin rapoarte.

Frontend-ul salveaza `userId`, `email`, `fullName` si `role` in `localStorage` dupa register/login. Pentru fluxurile de user trimite `?userId=...`, iar pentru endpointurile admin trimite automat headerul `X-User-Id`.

## Product images and UI design

Imaginile de produse si categorii sunt locale si statice. Produsele folosesc prioritar imaginile PNG organizate pe categorii reale din catalog, iar fallback-ul ramane un SVG local simplu.

- imaginile sunt in `frontend/public/product-images/`;
- imaginile PNG pe categorii sunt in `frontend/public/product-images/categories/`;
- fotografiile locale sunt in `frontend/public/product-images/photos/`;
- mapping-ul produs -> imagine este in `frontend/src/utils/productImages.ts`;
- fallback-ul este `frontend/public/product-images/default-sport-product.svg`;
- componentele citesc imaginile local, fara requesturi externe la runtime.

Elementele dinamice sportive sunt aplicate in designul general al aplicatiei, nu in pozele produselor. Interfata foloseste linii diagonale, linii curbe, forme geometrice, accente cyan si fulgere subtile in:

- Dashboard hero;
- header-ele de pagina;
- cardurile de recomandari;
- bannerul de categorii;
- navbar/logo;
- fundalul general.

Tema vizuala ramane albastru principal, alb, gri inchis, gri deschis si accente cyan/electric blue. UI-ul include:

- hero section pe Dashboard cu fotografie sportiva locala;
- navbar modern cu logo Fii Activ;
- carduri pentru recomandari cu scor si progress bar;
- carduri de produse cu imagini SVG locale simple;
- pachete afisate ca sumar vizual plus produse recomandate;
- chestionar cu progress indicator si optiuni selectabile ca butoane-card;
- admin dashboard cu carduri, tabele stilizate si grafice Recharts.

Accentele vizuale de layout sunt implementate prin CSS si componente SVG locale, de exemplu `frontend/src/components/SportEquipmentIcon.tsx`.

CSS-ul este organizat in `global.css`, `layout.css`, `forms.css`, `cards.css`, `admin.css`, `hero.css` si `animations.css`.

## Backend Setup

Backend-ul foloseste Java 21, Spring Boot 4.x, Spring Web MVC, Spring JDBC, Bean Validation si driverul PostgreSQL. Nu foloseste ORM: nu exista JPA, Hibernate, Spring Data JPA, Spring Data JDBC, `@Entity` sau repository-uri Spring Data. Accesul la date este facut prin SQL explicit, `JdbcTemplate`, `NamedParameterJdbcTemplate` unde va fi necesar, `RowMapper` si apeluri directe catre functii PL/pgSQL.

Configurare PostgreSQL:

```properties
spring.datasource.url=jdbc:postgresql://localhost:5432/sport_shop
spring.datasource.username=postgres
spring.datasource.password=your_password_here
spring.datasource.driver-class-name=org.postgresql.Driver
server.port=8081
```

Pentru demo, endpointurile care au nevoie de utilizator primesc `userId` ca query parameter, de exemplu `?userId=2`. Autentificarea este simplificata: `register` creeaza user si profil gol, iar `login` verifica parola salvata de backend pentru utilizatorii nou inregistrati si pentru conturile demo din seed.

Profilul foloseste:

- `GET /api/profile?userId=2`: returneaza profilul utilizatorului, impreuna cu emailul si numele din `app_user`; daca profilul lipseste, backend-ul creeaza un profil gol.
- `PUT /api/profile?userId=2`: face upsert in `user_profile` si returneaza profilul actualizat.

Pornire:

```powershell
cd backend
mvn clean test
mvn spring-boot:run
```

Endpointuri principale implementate:

- `POST /api/auth/register`
- `POST /api/auth/login`
- `GET /api/profile?userId=2`
- `PUT /api/profile?userId=2`
- `GET /api/questionnaire/questions`
- `POST /api/questionnaire?userId=2`
- `GET /api/questionnaire/history?userId=2`
- `POST /api/recommendations/generate/{questionnaireId}?userId=2`
- `GET /api/recommendations/{questionnaireId}?userId=2`
- `POST /api/packages/generate?userId=2`
- `GET /api/packages/{packageId}?userId=2`
- `GET /api/products`
- `GET /api/products/categories`
- `GET /api/products/{id}`
- `POST /api/orders/from-package/{packageId}?userId=2`
- `POST /api/orders?userId=2`
- `GET /api/orders/my?userId=2`
- `GET /api/admin/products`
- `POST /api/admin/products`
- `PUT /api/admin/products/{id}`
- `GET /api/admin/inventory`
- `PUT /api/admin/inventory/{productId}`
- `GET /api/admin/orders`
- `PUT /api/admin/orders/{orderId}/status?status=PAID`
- `GET /api/admin/reports/top-sports`
- `GET /api/admin/reports/revenue-by-sport`
- `GET /api/admin/reports/stock-alerts`
- `GET /api/admin/reports/user-level-distribution`
- `GET /api/admin/reports/budget-vs-order-value`
- `GET /api/admin/reports/recommendation-conversion`

Exemple rapide cu curl:

```bash
curl -X POST http://localhost:8081/api/auth/register \
  -H "Content-Type: application/json" \
  -d "{\"email\":\"nou@example.com\",\"password\":\"demo1234\",\"fullName\":\"User Nou\"}"
```

```bash
curl http://localhost:8081/api/questionnaire/questions
```

```bash
curl -X POST "http://localhost:8081/api/questionnaire?userId=2" \
  -H "Content-Type: application/json" \
  -d "{\"estimatedBudget\":550,\"answers\":[{\"questionId\":1,\"optionId\":1}]}"
```

Pentru creare chestionar real trebuie trimis cate un raspuns valid pentru intrebarile active. `questionId` si `optionId` se iau din `GET /api/questionnaire/questions`.

```bash
curl -X POST "http://localhost:8081/api/recommendations/generate/1?userId=2"
```

```bash
curl -X POST "http://localhost:8081/api/packages/generate?userId=2" \
  -H "Content-Type: application/json" \
  -d "{\"questionnaireId\":1,\"sportId\":4}"
```

```bash
curl -X POST "http://localhost:8081/api/orders/from-package/1?userId=2"
```

Comanda din cos:

```bash
curl -X POST "http://localhost:8081/api/orders?userId=2" \
  -H "Content-Type: application/json" \
  -d "{\"items\":[{\"productId\":1,\"quantity\":2},{\"productId\":4,\"quantity\":1}]}"
```

## Order flow

Comenzile sunt disponibile pentru conturile cu rol `USER`.

1. Userul completeaza profilul si chestionarul.
2. PostgreSQL genereaza recomandarile prin `generate_sport_recommendations`.
3. Userul genereaza un pachet prin `generate_equipment_package`.
4. In pagina pachetului apasa `Plaseaza comanda` sau adauga produse in `Cos` din pagina Produse.
5. Backend-ul apeleaza explicit functia PostgreSQL `place_order_from_package(p_user_id, p_package_id)` pentru pachete sau `place_order_from_items(p_user_id, p_items)` pentru cos.
6. Baza de date verifica daca pachetul apartine userului, blocheaza stocurile, verifica stocul suficient si abia apoi creeaza `customer_order` si `order_item`.
7. Stocurile din `inventory` sunt scazute in aceeasi functie PL/pgSQL.
8. Comanda apare in `Comenzile mele`, cu status initial `CREATED`.

Reguli:

- doar rolul `USER` poate plasa comenzi;
- conturile `ADMIN` gestioneaza produse, stocuri, comenzi si rapoarte, dar nu plaseaza comenzi user;
- `INSUFFICIENT_STOCK` este returnat ca `409 Conflict`;
- `PACKAGE_NOT_FOUND_OR_FORBIDDEN` este returnat ca `403 Forbidden`;
- lipsa `userId` este tratata ca request invalid.

Exceptii SQL prinse de backend:

- `INSUFFICIENT_STOCK` -> `409 Conflict`
- `INCOMPLETE_QUESTIONNAIRE` -> `400 Bad Request`
- `PACKAGE_NOT_FOUND_OR_FORBIDDEN` -> `403 Forbidden`
- `Only USER accounts can place orders.` -> `403 Forbidden`
- alte erori SQL -> `500 Internal Server Error`

Raspunsurile de eroare folosesc forma:

```json
{
  "code": "INSUFFICIENT_STOCK",
  "message": "INSUFFICIENT_STOCK: Stoc insuficient pentru produsul ...",
  "timestamp": "2026-05-16T12:00:00",
  "path": "/api/orders/from-package/1"
}
```

## Endpointuri planificate

- `POST /api/auth/register`
- `POST /api/auth/login`
- `GET /api/profile`
- `PUT /api/profile`
- `GET /api/questionnaire/questions`
- `POST /api/questionnaire`
- `GET /api/questionnaire/history`
- `POST /api/recommendations/generate/{questionnaireId}`
- `GET /api/recommendations/{questionnaireId}`
- `POST /api/packages/generate`
- `GET /api/packages/{packageId}`
- `GET /api/products`
- `GET /api/products/categories`
- `GET /api/products/{id}`
- `POST /api/orders/from-package/{packageId}`
- `GET /api/orders/my`
- `GET /api/admin/products`
- `POST /api/admin/products`
- `PUT /api/admin/products/{id}`
- `GET /api/admin/inventory`
- `PUT /api/admin/inventory/{productId}`
- `GET /api/admin/reports/top-sports`
- `GET /api/admin/reports/revenue-by-sport`
- `GET /api/admin/reports/stock-alerts`
- `GET /api/admin/reports/user-level-distribution`

## Functii PL/pgSQL

- `determine_user_level(p_questionnaire_id INT)`
- `calculate_sport_score(p_questionnaire_id INT, p_sport_id INT)`
- `generate_sport_recommendations(p_questionnaire_id INT)`
- `generate_equipment_package(p_user_id INT, p_questionnaire_id INT, p_sport_id INT)`
- `place_order_from_package(p_user_id INT, p_package_id INT)`

## Triggere

- `BEFORE UPDATE ON inventory`: actualizeaza `updated_at`.
- `AFTER UPDATE ON inventory`: creeaza alerte cand stocul scade sub minim.
- `AFTER UPDATE OF price ON product`: auditeaza modificarile de pret.

## Exceptii planificate

- `INSUFFICIENT_STOCK`
- `INCOMPLETE_QUESTIONNAIRE`
- `PACKAGE_NOT_FOUND_OR_FORBIDDEN`

Backend-ul va prinde `DataAccessException` intr-un `@RestControllerAdvice` si va returna coduri HTTP potrivite.

## Rapoarte

- Top sporturi recomandate.
- Venituri pe sport.
- Distributia utilizatorilor pe nivel.
- Produse cu stoc sub minim.
- Conversie recomandare -> comanda.
- Buget mediu declarat vs valoare medie comanda.

## Demo accounts

- `admin@gmail.com` / `admin` -> `ADMIN`
- `admin@sportshop.test` / `admin123` -> `ADMIN`
- `user@sportshop.test` / `user123` -> `USER`
- conturile istorice din seed, precum `ana.popescu@example.com`, folosesc parola `demo1234` si rol `USER`.

Autentificarea este simplificata pentru demo: parolele sunt salvate cu prefixul `demo:` in seed/backend, nu ca implementare de securitate de productie.

## Roles

- `USER`: profil, chestionar, recomandari, pachete, comenzi si istoric comenzi.
- `ADMIN`: produse, stocuri, comenzi si rapoarte.

Frontend-ul ascunde linkurile admin pentru userii normali. Backend-ul protejeaza endpointurile `/api/admin/**` prin headerul `X-User-Id`: daca userul nu exista sau nu are rol `ADMIN`, raspunsul este `403 Forbidden`.

## Admin product management

Adminul poate adauga si edita produse din pagina `Admin produse`.

- categoriile sunt incarcate din PostgreSQL prin `GET /api/products/categories`;
- formularul foloseste dropdown real pentru categorie;
- requestul trimite `categoryId` la backend;
- backend-ul valideaza ca `categoryId` exista in `product_category`;
- la creare, produsul primeste automat inventar initial cu `quantity = 0` si `min_quantity = 0`;
- stocul se modifica ulterior din pagina `Admin stocuri`.

## Admin order management

Adminul poate vedea comenzile tuturor utilizatorilor din pagina `Admin Comenzi`.

- comenzile sunt incarcate prin `GET /api/admin/orders`;
- fiecare comanda afiseaza userul, pachetul, totalul, produsele si data;
- statusul poate fi schimbat prin `PUT /api/admin/orders/{orderId}/status?status=...`;
- statusurile acceptate sunt `CREATED`, `PAID` si `CANCELLED`;
- endpointurile sunt protejate prin headerul `X-User-Id`, la fel ca restul paginilor admin.

## De demonstrat la prezentare

1. Completarea profilului si chestionarului.
2. Recomandari generate in PostgreSQL, nu in Java.
3. Pachet de echipamente generat automat din reguli si stoc.
4. Plasare comanda cu verificare de stoc in baza de date.
5. Triggere pentru alerte si audit.
6. Rapoarte admin din SQL.
