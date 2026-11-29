# PS026: Enterprise Healthcare Operations & Patient Consultation Platform
## ApexCare Health Systems - SOA Architecture Implementation

This project implements a microservices-based clinical workflow solution with independent service tiers.

### Architecture Components
1. **Eureka Server**: Central service registry for automated discovery and routing.
2. **API Gateway**: Handles request mapping, routing, and applies the custom `JwtAuthenticationFilter`.
3. **Auth Service**: Issues secure JSON Web Tokens (JWT) for secure endpoints.
4. **Patient Service**: Manages customer profiles and electronic medical records autonomously.
5. **Appointment Service**: Handles calendar scheduling and maps patient details via synchronous inter-service communication.
6. **Billing Service**: Processes pricing and invoices automated statements.

### How to Run
1. Start `eureka-server` on port `8761`.
2. Start `api-gateway` on port `8080`.
3. Start `auth-service`, `patient-service`, `appointment-service`, and `billing-service`.
4. Generate a bearer token via `/api/auth/login` and pass it as an Authorization header to perform standard operations safely.
