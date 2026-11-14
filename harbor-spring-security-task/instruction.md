# Fix the public authorization endpoint

A small Spring Boot application is available at `/workspace/app`. It uses Java 17, Spring Boot, Spring Security, Spring Data JPA, and an in-memory H2 database.

The application has two bugs: `POST /api/auth/authorize` is intended to be reachable without an existing HTTP authentication session so that a client can submit credentials and have them checked, but the security configuration currently requires authentication first. Also, `GET /api/me` currently returns HTTP 401 even when the request has valid HTTP Basic credentials.

## Required behavior

1. Make `POST /api/auth/authorize` publicly reachable at the HTTP security-filter level.
2. The endpoint must authenticate the username and password in its JSON request body. Do not treat `permitAll()` as successful credential authentication.
3. Valid credentials must return HTTP 200 and JSON containing the authenticated username and authorities.
4. Invalid credentials must return HTTP 401.
5. `GET /api/me` must remain protected: no credentials returns HTTP 401; valid HTTP Basic credentials return HTTP 200 and the authenticated username. Do not make this endpoint public.
6. Keep the existing H2-backed `User` model, seeded account, and application structure. Do not hardcode a successful response or disable Spring Security globally.

The seeded test account is `admin` with password `admin123`. The application listens on port 8080. Build and run it using Maven.

Make the smallest appropriate changes in `/workspace/app` to fix both bugs. Do not modify the verifier or task configuration.
