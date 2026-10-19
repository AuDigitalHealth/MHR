{% include status-progress.md status="wip" %}

### Overview

This page describes the MedicationRequest-specific requirements and examples for uploading a prescription to the MHR FHIR Façade. The common request, validation, persistence, and response pattern for first-class resources is described in [MHR FHIR Gateway - Upload first-class resource](mofFhirGateway_upload_firstclass.html).

### MedicationRequest upload inputs

The request **SHALL** use the common first-class upload interaction and submit a single `MedicationRequest` that conforms to the [Common_MedicationRequest](StructureDefinition-common-medicationrequest.html) profile.

```HTTP
POST <base>/MedicationRequest
Accept: application/fhir+json
```

For example:

{% fragment MedicationRequest/medicationrequest-lipitor-example-1 JSON %}

### MedicationRequest-specific processing

The façade instigates validation of the submitted resource against `Common_MedicationRequest`, including terminology requirements, as described in the common upload pattern. 

### MedicationRequest-specific outputs

#### Validation failure

A validation failure is returned as an `OperationOutcome`. For example, the following illustrative response reports a missing mandatory `subject` element and an unknown code for `status`. The HTTP status shown is provisional; confirm the status-code mapping in the common upload contract.

```HTTP
HTTP/1.1 422 Unprocessable Entity
Content-Type: application/fhir+json
```

{% fragment OperationOutcome/medicationrequest-validate-failure JSON %}

#### Resource creation success

Following successful validation and successful creation, the submitted `MedicationRequest` is persisted with associated `DocumentReference` and `Provenance` resources. The contained `Medication` resource is not separately persisted. The response follows the common first-class upload contract; this example shows the created MedicationRequest's public URL in the `Location` header.

```HTTP
HTTP/1.1 201 Created
Location: https://<base>/MedicationRequest/533003/_history/1
```

{% fragment OperationOutcome/medicationrequest-create-success JSON %}

#### Resource creation failure

If creation fails, the façade returns an HTTP error and an `OperationOutcome` according to the common first-class upload contract. The status code and failure behavior shown here are provisional pending confirmation with MoF architects and engineers.

```HTTP
HTTP/1.1 500 Internal Server Error
Content-Type: application/fhir+json
```

{% fragment OperationOutcome/medicationrequest-create-failure JSON %}
