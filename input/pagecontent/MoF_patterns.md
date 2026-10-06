## Executive Summary (Leadership)

- MoF supports clinical document upload using FHIR Document Bundles via `POST <base_url>/Bundle`.
- Each document is submitted as an immutable package, represented by a Bundle with `Composition` as the first entry.
- Health API Gateway is the secure front door for all upload traffic.
- MoF Facade orchestrates validation, routing, and response handling.
- Profile Repository validates structure, terminology, and conformance against approved implementation guides.
- MHR Services Adapter applies business rules and coordinates coexistence flows.
- MoF NRS stores new provider-uploaded FHIR content as the clinical source of truth.
- Existing MHR services continue to manage indexing/discoverability through RLS during transition.
- Failures return standard FHIR `OperationOutcome`; all transactions are audited and logged.
- Outcome: standards-based uploads now, with controlled interoperability during legacy transition.

## Upload Clinical Document as FHIR Bundle (IG Narrative)

### Overview

The Upload Document transaction enables an authorised client to submit a clinical document to My Health Record on FHIR (MoF) as a FHIR Document Bundle. This aligns with the MoF upload model where document-style clinical content (for example discharge summaries and shared health summaries) is posted to the Bundle endpoint and persisted as an immutable package.

### Actor roles

|Actor|Role|
|-|-|
|Health API Gateway|Secure entry point for inbound API calls. Handles gateway security controls and forwards requests to MoF components.|
|MoF Facade|Entry point for MoF FHIR orchestration. Coordinates validation, routing, and downstream processing.|
|Profile Repository|Performs runtime validation against implementation guides, profiles, and terminology assets.|
|MHR Services Adapter|Applies business rules, handles routing by workflow/document type, and coordinates coexistence integration pathways.|
|MoF NRS|Persists uploaded FHIR clinical content for new provider-uploaded FHIR data.|
|OSB/Existing MHR services|Supports legacy indexing and storage pathways required during coexistence and transition.|

### Preconditions

- The client is authenticated and has a valid bearer token.
- The caller is authorised for upload operations under existing MHR OES policy controls.
- Required implementation guide packages and terminology dependencies are available in the Profile Repository.
- Upstream malware scanning has been completed before payload arrival at the FHIR gateway boundary.

### Upload request message

This transaction uses:

```HTTP
POST [base]/Bundle
```

Expected content for a FHIR Document Bundle:

- The first entry is a `Composition` resource containing document metadata.
- All resources referenced by `Composition` are included in the Bundle.
- Attachments may be included where clinically required.

### Overall process

1. Client submits `POST /Bundle` through Health API Gateway.
2. Gateway forwards request to MoF Facade.
3. MoF Facade invokes Profile Repository validation (profile and terminology checks).
4. MoF Facade routes to the relevant MHR Services Adapter upload pathway.
5. Adapter applies business rules and persists incoming FHIR content to MoF NRS.
6. Adapter coordinates required coexistence submission to existing MHR integration services.
7. System returns a success response (or failure) to the client via the same path.

### Validation and conformance rules

- Payload must conform to the approved FHIR profiles for the document type.
- Terminology validation is performed using terminology assets associated with loaded implementation guides.
- Document/resource-specific business rules are validated before final persistence.
- On validation failure, the system returns an `OperationOutcome` with appropriate HTTP error status.

### Response and error handling

Successful upload:

- FHIR document upload returns a success response including generated identifiers needed for subsequent retrieval and traceability.

Failure response:

- Invalid payloads or failed rule checks return a structured `OperationOutcome`.
- Other error conditions follow API error semantics defined in detailed design.

### Auditing and logging

- Each upload transaction is written to the audit store.
- Each upload transaction is written to the transaction log.
- Logs support traceability, operational troubleshooting, and assurance reporting.

### Implementation checklist

- Confirm `POST /Bundle` contract and profile set for each document class.
- Enforce `Composition`-first Bundle construction in client conformance guidance.
- Load and version required IG packages in Profile Repository.
- Configure terminology retrieval/caching to support validation performance.
- Apply OES authorisation checks prior to downstream processing.
- Implement adapter routing for upload versus update pathways.
- Persist FHIR payload in MoF NRS and maintain response identifiers.
- Ensure coexistence integration path is enabled for indexing/discoverability.
- Return consistent `OperationOutcome` errors for validation failures.
- Verify audit and transaction logs for every request.


