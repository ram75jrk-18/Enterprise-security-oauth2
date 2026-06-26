# Week 14 Security Checklist

| Control | Status | Evidence |
|---|---|---|
| OAuth2/JWT authentication implemented | Complete | `AuthController`, `JwtTokenService`, `SecurityConfig` |
| Secure API access configured | Complete | `/api/secure/**` requires bearer token |
| Role-based access control | Complete | USER and ADMIN role checks |
| Admin endpoint protected | Complete | `@PreAuthorize("hasRole('ADMIN')")` |
| Passwords handled securely | Complete | BCrypt password encoder with strength 12 |
| Sensitive data encryption | Complete | AES/GCM encryption service |
| Stateless session management | Complete | `SessionCreationPolicy.STATELESS` |
| CORS restriction | Complete | Allows trusted frontend origin only |
| Security headers | Complete | HSTS, frame deny, content security policy |
| Input validation | Complete | `@Valid`, `@NotBlank` DTO validation |
| Automated tests | Complete | `SecurityIntegrationTest` |
| Vulnerability scanning | Complete | OWASP Dependency Check Maven plugin |
