### Overview

This page describes the common pattern for uploading first-class FHIR resources to the MHR FHIR Façade. Resource-specific pages identify the supported resource type, applicable profile, any resource-specific processing, and examples.

#### Sequence diagram

```mermaid
sequenceDiagram
  autonumber
  participant Client as FHIR Client
  participant Facade as MHR FHIR Façade
  participant Validation as Profile and terminology validation
  participant Adapter as MoF Adapter
  participant NRS as MoF NRS

  Client->>Facade: POST /<<resource>> (FHIR R4)
  Facade->>Validation: Validate against applicable profile and terminology
  Validation-->>Facade: Validation result
  alt Validation succeeds
    Facade->>Adapter: Forward request for persistence
    Adapter->>NRS: Persist transaction
    NRS-->>Adapter: Persistence result and created resource references
    Adapter-->>Facade: Persistence result
    Facade-->>Client: 201 Created with Location of created resource
  else Validation fails
    Facade-->>Client: Error response with OperationOutcome
  end
```

##### Overview of steps

1. The FHIR Client sends a `POST` request to the endpoint for the resource type being uploaded, for example, `/MedicationRequest`.
2. The MHR FHIR Façade instigates validation of the submitted resource against the profile applicable to that resource type, including terminology requirements. The resource-specific upload page identifies the profile.
3. The validation result is returned to the MHR FHIR Façade.
4. When validation succeeds, the façade forwards the request for persistence.
5. The submitted resource is sent for persistence within a transaction Bundle.
6. The MoF NRS returns the persistence result to the adapter.
7. The adapter returns the persistence result to the façade.
8. The façade returns the persistence result to the client when the resource is successfully created.
9. The alternate path when validation fails, the façade returns an error response with an `OperationOutcome` describing the validation issues.

### Assumptions

The submitting client is assumed to have the necessary authentication and authorisation to perform the upload operation. TODO - add reference to the relevant content

### Inputs

The uploading client **SHALL** send a single FHIR resource instance in the request body and include the HTTP headers required by the interface.

The resource-specific upload pages identify the resource type, applicable profile, and any additional requirements for the request body.

#### HTTP Headers

To be confirmed:

The request SHALL set `Content-Type` to the FHIR media type matching its body (`application/fhir+json` or `application/fhir+xml`) and SHALL use `Accept` to indicate the response representation. Additional required headers, including authorization and any correlation headers, remain to be confirmed and SHALL be documented here or in linked common interface and security guidance before publication.

The client-facing response SHALL include a `Location` header identifying the created resource at its public MHR FHIR URL. Where resource versioning is supported, the URL SHOULD identify the created version, for example:

```HTTP
Location: https://<base>/<resourceType>/<id>/_history/<versionId>
```

#### Request body

The body **SHALL** contain one resource of the resource type specified by the endpoint and **SHALL** conform to the profile identified on that resource type's upload page.

### Processing

The façade's validation and public response are part of the API contract. The adapter's transaction Bundle, persistence process, and storage-provider response are internal implementation details.

### Outputs

On successful creation, the façade **SHALL** return `201 Created` and a `Location` header for the created resource.

On validation or persistence failure, the façade **SHALL** return an appropriate HTTP error status and an `OperationOutcome`. The status-code mapping and failure behavior are to be confirmed. The response **SHALL** describe the issue without exposing internal diagnostics or sensitive information.

### Example

#### Success

See the resource-specific upload page for a complete request and response example.

#### Failure

See the resource-specific upload page for representative validation or persistence failure examples.
