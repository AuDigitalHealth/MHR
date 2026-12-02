{% include status-progress.md status="wip" %}

### Overview

This page describes the MHR logical removal pattern for hiding an existing item from ordinary discovery and viewing rather than performing a permanent CRUD-style delete.

This distinction is important: the MHR API does not presently expose a standard FHIR `DELETE` operation for stored clinical content as a general-purpose data-removal feature. Instead, "removal" is mediated by a custom FHIR operation on the Patient endpoint, using a `Parameters` resource in the request body. This is a logical removal / concealment capability and is not to be interpreted as CRUD delete semantics.

### Scope and out-of-scope behaviour

The supported removal feature is intentionally narrow and is limited to a logical removal of selected content from normal discovery and viewing workflows.

### Operation pattern

The current MHR operation pattern is a custom operation named `$MHR_Remove_Document`, invoked on the Patient endpoint. The operation is not a standard FHIR resource-level `DELETE`; it is a patient-scoped action that identifies the target document or resource to be hidden from normal discovery and display.

This capability is exposed in the MHR API Gateway CapabilityStatement as a Patient resource operation, with the canonical definition URL `http://digitalhealth.gov.au/fhir/mhr/OperationDefinition/mhr-remove-document`.

Refer to the [MHR Remove Document OperationDefinition](OperationDefinition-mhr-remove-document.html) for full details of the operation's parameters, constraints, and expected behaviour.

Example invocation pattern:

```HTTP
POST [base]/Patient/$remove-document
Content-Type: application/fhir+json
Accept: application/fhir+json
```

The request body **SHALL** be a FHIR `Parameters` resource. At a minimum, it identifies the patient for whom the document or item is being removed, the document id of the item to be removed, and the reason for the removal.

### Request body structure

The request body is expected to be a `Parameters` resource similar to the following pattern:

```json
{
  "resourceType": "Parameters",
  "parameter": [
    {
      "name": "patientIdentifier",
      "valueIdentifier": {
        "system": "http://ns.electronichealth.net.au/id/hi/ihi/1.0",
        "value": "8003608833357361"
      }
    },
    {
      "name": "documentId",
      "valueString": "1.2.36.1.2001.1005.58.123456789"
    },
    {
      "name": "removalReason",
      "valueCode":  "ElectToRemove"
    }
  ]
}
```

This example is illustrative only. The MHR contract may require or permit additional parameters such as an identifier, a reason code, the requesting party, or a timestamp. Any operation-specific parameter names and constraints are to be confirmed by the implementation contract and should be treated as normative only when formally published in the final Interface definition.

### Processing expectations

When the operation is accepted, the API Gateway **SHALL** validate the request and ensure that the target item is recognised as a valid patient-scoped document or resource before applying the logical removal. The gateway **SHALL** return a successful response only when the removal request is valid and authorised.

The underlying processing may update internal visibility flags or metadata so that the item is no longer returned in ordinary discovery and display operations, without altering the underlying stored artefact in the manner of a standard delete.

For document-style content, this removal state is expected to become visible on the corresponding [MHR DocumentReference](StructureDefinition-mhr-documentreference.html) registry entry, via an extension anticipated to carry the `removalReason` value defined in the [DocumentReference Removal Reason CodeSystem](CodeSystem-documentreference-removal-reason-cs.html). That extension is not yet published and is to be confirmed.

### Success and failure responses

On success, the API Gateway **SHOULD** return an HTTP success status (for example `200 OK`) together with an `OperationOutcome` instance summarising the result; for example

```json
{
  "resourceType": "OperationOutcome",
  "issue": [
    {
      "severity": "information",
      "code": "informational",
      "details": {
        "text": "Document 1.2.36.1.2001.1005.54.123456789 was removed."
      }
    }
  ]
}
```

On failure, the API Gateway **SHALL** return an appropriate HTTP error response and an `OperationOutcome` describing the issue, for example:

- the target document or resource is not found
- the target does not belong to the patient in the request context
- the operation is not authorised for the caller
- the request payload is invalid or incomplete

### Relationship to upload, discovery, and retrieval

This feature is best documented alongside upload, discovery, and retrieval as a separate logical-removal capability rather than as a standard CRUD `delete` interface. Its purpose is complementary to the other interfaces: content can be uploaded, discovered, retrieved, and in a patient-directed scenario hidden from normal presentation without being physically deleted from the backend system.

This page therefore documents the logical-removal pattern as a custom FHIR operation and explicitly excludes conventional server-side deletion as out of scope for the MHR FHIR API Gateway.
