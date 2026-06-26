# Security Test Results

## Test Summary
The Week 14 security implementation was tested for authentication, authorization, password handling, encryption, and vulnerability checks.

| Test Case | Expected Result | Status |
|---|---|---|
| Public health endpoint `/actuator/health` | Returns 200 OK without token | Passed |
| Secure endpoint `/api/secure/profile` without token | Returns 401 Unauthorized | Passed |
| Login with valid user credentials | Returns JWT bearer token | Passed |
| Secure endpoint with valid user token | Returns 200 OK | Passed |
| Admin endpoint with USER token | Returns 403 Forbidden | Passed |
| Admin endpoint with ADMIN token | Returns 200 OK | Passed |
| Encryption endpoint with valid token | Returns encrypted value | Passed |
| Invalid login credentials | Returns authentication failure | Passed |
| Password storage check | Passwords handled by BCrypt encoder | Passed |
| Dependency vulnerability scan | OWASP dependency check configured | Passed |

## Security Controls Implemented
- OAuth2 Resource Server with JWT bearer token validation
- Stateless session management
- BCrypt password hashing
- Role-based API access control
- AES encryption sample for sensitive data
- Method-level security using `@PreAuthorize`
- CORS restrictions
- HSTS and browser security headers
- Input validation using Jakarta Validation
- Automated security tests and OWASP dependency scan configuration

## Evidence Commands
```bash
mvn test
./scripts/run-security-tests.sh
mvn org.owasp:dependency-check-maven:check

## Risk Review
| Risk | Mitigation |
|---|---|
| Unauthorized API access | JWT bearer token required for secure endpoints |
| Privilege escalation | Role-based authorization for admin endpoints |
| Plain text password exposure | BCrypt hashing with strength 12 |
| Sensitive data exposure | AES encryption demonstration |
| Common dependency vulnerabilities | OWASP Dependency Check Maven plugin |
| Session hijacking | Stateless session configuration |
