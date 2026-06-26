# Week 14 Documentation: Enterprise Authentication and Security

## 1. Overview
This project strengthens application security by implementing OAuth2-based bearer token authentication and secure API access. The application provides a login endpoint that issues JWT access tokens and protects business APIs using Spring Security.

## 2. Architecture
Client applications authenticate by sending valid credentials to `/api/auth/login`. After successful authentication, the server returns a JWT access token. The client includes this token in the `Authorization` header for secure API requests.

```text
Client -> Login API -> Authentication Manager -> JWT Token Service -> Access Token
Client -> Secure API + Bearer Token -> JWT Validation -> Role Check -> API Response
```

## 3. Authentication Flow
1. User submits username and password.
2. Spring Security validates the credentials.
3. Password verification uses BCrypt.
4. JWT token is generated with username, roles, issuer, issued time, and expiration time.
5. Client sends token using `Authorization: Bearer <token>`.
6. OAuth2 Resource Server validates token signature and expiry.
7. API access is allowed or denied based on user role.

## 4. API Protection
- `/api/auth/**` is public for login.
- `/actuator/health` is public for health checks.
- `/api/secure/profile` requires USER or ADMIN role.
- `/api/secure/encrypt` requires USER or ADMIN role.
- `/api/secure/admin/report` requires ADMIN role.

## 5. Secure Password Handling
Passwords are encoded using BCrypt with strength 12. Plain text passwords are not stored or returned by APIs.

## 6. Encryption
The project includes an AES encryption service to demonstrate secure handling of sensitive data. In production, encryption keys should be stored in a secure vault such as AWS Secrets Manager, Azure Key Vault, HashiCorp Vault, or Kubernetes Secrets.

## 7. Security Testing
The project includes automated JUnit integration tests and a shell-based security test script. The tests verify public access, blocked access without tokens, successful login, allowed secure access, and denied admin access for normal users.

## 8. Vulnerability Checks
OWASP Dependency Check is configured in the Maven build. This helps detect known vulnerabilities in project dependencies.

## 9. Deliverables Mapping
| Requirement | Completed File/Feature |
|---|---|
| Implement OAuth2 authentication flow | `SecurityConfig.java`, `AuthController.java`, `JwtTokenService.java` |
| Configure secure API access | `SecurityConfig.java`, `SecureApiController.java` |
| Apply encryption and secure password handling | `EncryptionService.java`, BCrypt `PasswordEncoder` |
| Perform security testing and vulnerability checks | `SecurityIntegrationTest.java`, `run-security-tests.sh`, OWASP plugin |
| Documentation | `README.md`, `docs/WEEK14_DOCUMENTATION.md`, `docs/SECURITY_TEST_RESULTS.md` |

## 10. Submission Instructions
Upload the full project ZIP file. The evaluator can run the application using Maven and verify the security implementation using the provided test commands and Postman collection.
