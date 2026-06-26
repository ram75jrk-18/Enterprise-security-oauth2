# Week 14 Enterprise Authentication and Security

## Objective
This project implements enterprise-level authentication and API security using Spring Boot, Spring Security, OAuth2 Resource Server, JWT access tokens, BCrypt password hashing, role-based access control, encryption, and security testing.

## Features
- OAuth2-style bearer token authentication using JWT
- Secure login API
- Protected REST APIs using bearer token access
- Role-based access control for USER and ADMIN
- BCrypt secure password handling
- AES encryption example for sensitive payloads
- Stateless session configuration
- CORS restriction
- Security headers: HSTS, frame protection, and content security policy
- Integration tests for authentication and authorization
- OWASP Dependency Check configuration
- Postman collection and cURL test script

## Demo Users
| Username | Password | Role |
|---|---|---|
| user | User@12345 | USER |
| admin | Admin@12345 | ADMIN, USER |

## Run Locally
```bash
mvn spring-boot:run
```

Application URL:
```text
http://localhost:8080
```

## API Endpoints

### Public Login
```http
POST /api/auth/login
Content-Type: application/json

{
  "username": "user",
  "password": "User@12345"
}
```

### Secure User Profile
```http
GET /api/secure/profile
Authorization: Bearer <access_token>
```

### Encrypt Sensitive Data
```http
POST /api/secure/encrypt
Authorization: Bearer <access_token>
Content-Type: application/json

{
  "plainText": "Sensitive payroll data"
}
```

### Admin-only Report
```http
GET /api/secure/admin/report
Authorization: Bearer <admin_access_token>
```

## Run Tests
```bash
mvn test
```

## Run Security Test Script
Start the application first, then run:
```bash
./scripts/run-security-tests.sh
```

## Run OWASP Vulnerability Scan
```bash
mvn org.owasp:dependency-check-maven:check
```

The HTML report is generated under:
```text
target/dependency-check-report.html
```

## Secure Coding Standards Followed
1. Passwords are hashed using BCrypt and are never stored in plain text.
2. APIs are protected with OAuth2 bearer token security.
3. JWT tokens include expiration time and user roles.
4. Role-based access control prevents normal users from accessing admin APIs.
5. The application uses stateless sessions to reduce session hijacking risk.
6. Input validation is applied on login and encryption requests.
7. Security headers are configured to reduce common browser-based attacks.
8. CORS is restricted to trusted frontend origin.
9. Dependency vulnerability scanning is included through OWASP Dependency Check.
10. Secrets are externalized through environment variables for production.

## Production Notes
Before production deployment, update these environment variables:
```bash
export JWT_SECRET="use-a-long-random-secret-key-at-least-64-characters"
export APP_ENCRYPTION_KEY="16CharSecretKey!"
```

For real enterprise production, connect to an identity provider such as Okta, Azure AD, Keycloak, or Auth0 and use authorization code flow with PKCE.
