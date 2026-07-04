# Sarafrika Backend & Database

Backend starter for the Sarafrika ecosystem using Java Spring Boot and PostgreSQL.

## Included

- Java Spring Boot 3.3
- PostgreSQL database via Docker Compose
- Flyway migrations
- JPA entities and repositories
- REST APIs for:
  - Products
  - Marketplace listings
  - Events
- Initial database schema for:
  - Users
  - Product applications
  - Courses
  - Skills Wallet
  - Certificates
  - Marketplace
  - Events
  - Camp programs
  - Community groups

## Products Seeded

- Elimika
- Shop
- Eneza
- Myuzinc
- Events
- Camp Sarafrika
- Sarafrika Connect

## Run locally

```bash
docker compose up -d
mvn spring-boot:run
```

API base:

```text
http://localhost:8080/api
```

Test endpoints:

```text
GET /api
GET /api/products
GET /api/products/elimika
GET /api/marketplace/listings
GET /api/events
```

## Connect to Next.js

In the frontend `.env.local`:

```env
NEXT_PUBLIC_API_URL=http://localhost:8080/api
```

## Next Recommended Backend Modules

1. Authentication and user roles
2. Elimika learning module
3. Skills Wallet and certificates
4. Shop checkout and payments
5. Ticketing and QR validation
6. Camp registration
7. Community groups and messaging
8. Admin dashboard APIs
