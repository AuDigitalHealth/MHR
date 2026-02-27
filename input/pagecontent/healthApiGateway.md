### Overview

The Health API Gateway is the single, secure entry point for all client (B2B/B2C) access to My Health Record services.
It front‑doors every FHIR request, performs identity and coarse‑grained access control, initiates security scanning of uploads, and then routes validated traffic to downstream MoF/MoC components. Functionally, it is the 3scale API Gateway (on Red Hat OpenShift) integrated with Red Hat Keycloak, and it brokers traffic to the Smile‑based MoF components and the legacy MHR stack.

### Exposed APIs

APIs exposed by the Health API Gateway to client clinical information FHIR applications:

- Get document list
- Get document - Bundle
- Get document - non-Bundle
- Get view - complex
- Get view - simple
- Upload document - Bundle
- Upload document - non-Bundle
- Replace
- Delete
- Get metadata
