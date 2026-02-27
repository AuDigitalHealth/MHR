### Overview

The FHIR Gateway is a Smile Health Data Platform (HDP) component that acts as the secure, validated entry point for all FHIR requests within the MoF solution.
It proxies and orchestrates traffic to downstream FHIR endpoints, performing request validation, auditing, transaction logging, and automatic XML/JSON conversion, while delegating document‑type–specific processing to the MHR Adapters.

### Exposed APIs

APIs exposed by the MoF FHIR Gateway to the Health API Gateway:

- [Get document list](mofFhirGateway-getDocumentList.html)
- [Get document - Bundle](mofFhirGateway-getDocumentBundle.html)
- [Get document - non-Bundle](mofFhirGateway-getDocumentNonBundle.html)
- Get view - complex
- Get view - simple
- Upload document - Bundle
- Upload document - non-Bundle
- Replace
- Delete
- Get metadata
