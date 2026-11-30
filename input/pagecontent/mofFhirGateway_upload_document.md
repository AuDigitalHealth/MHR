{% include table-styles.md %}

{% include status-progress.md status="wip" %}

### Overview

This page describes the common pattern for uploading document-style clinical content to the MHR FHIR API Gateway as a complete FHIR Clinical Document, following the architecture defined by the [HL7 International FHIR Clinical Documents Implementation Guide](http://hl7.org/fhir/uv/fhir-clinical-document). The document itself is a FHIR `Bundle` of type `document`, conforming to the [MHR Document Bundle](StructureDefinition-mhr-documentbundle.html) profile, whose first entry is a [MHR Composition](StructureDefinition-mhr-composition.html) indexing the remaining clinical content entries.

The uploading client **SHALL** also submit a [MHR DocumentReference](StructureDefinition-mhr-documentreference.html) registry entry alongside the document Bundle, in the same upload transaction, to support later discovery and retrieval without needing to fetch the full document - refer to [MHR FHIR API Gateway - Get document list](mofFhirGateway_discovery_document.html) and [MHR FHIR API Gateway - Get document](mofFhirGateway_retrieval_document.html). This follows the IHE Mobile access to Health Documents (MHD) ["Provide Document Bundle" \[ITI-65\]](https://profiles.ihe.net/ITI/MHD/ITI-65.html) pattern, including its "ITI-65 FHIR Documents Publish" option of carrying a FHIR Document Bundle rather than a `Binary`. The alternative - the MHR FHIR API Gateway deriving the DocumentReference from the Composition, as described by IHE MHD's "Generate Metadata Option" [ITI-106] - was considered and not adopted, because registry-only metadata (for example confidentiality/security labelling, practice setting, format code) is not always derivable from the Composition alone, and because it is consistent with this guide's existing pattern of client-supplied business identifiers for first-class resources.

> **Supersede/versioning of an existing document Bundle is out of scope of this page and is to be confirmed.** The mechanism used to link a new document revision to the one it replaces (for example `DocumentReference.relatesTo`, or the Information Instance/Set Identifier lineage used for first-class resources) has not yet been decided. Until that decision is made, this page covers only the upload of a new, standalone document Bundle and its DocumentReference.

### Assumptions

The submitting client is assumed to have the necessary authentication and authorisation to perform the upload operation - refer to [OAuth Developer Guide for Organisation Access to MHR FHIR APIs](OAuth-Developer-Guide.html) for full details.

### Upload process for newly submitted document Bundles

#### Sequence diagram

In the following sequence diagram, the common upload interactions for document-style content is illustrated, showing the flow from the FHIR Client to the MHR FHIR API Gateway, internal processing, and persistence in the MHR National Repository Service (NRS).

```mermaid
sequenceDiagram
  autonumber
  participant Client as FHIR Client
  participant Gateway as MHR API Gateway
  participant Processor as Internal processing layer
  participant NRS as MHR NRS

  Client->>Gateway: POST / (transaction Bundle containing DocumentReference and document Bundle)
  Gateway->>Processor: Send for processing
  Processor->>Processor: Validate submitted DocumentReference and document Bundle
  Processor->>Processor: Cross-check DocumentReference metadata is consistent with the Composition
  alt Validation succeeds
    Processor->>NRS: Forward DocumentReference and document Bundle for persistence
    NRS->>NRS: Persist DocumentReference and document Bundle
    NRS-->>Gateway: Persistence result
    Gateway-->>Client: Success response 200 back to client with transaction-response Bundle
  else Validation fails
    Gateway-->>Client: Error response with OperationOutcome
  end
```

##### Overview of steps

1. The FHIR Client sends a `POST` request to the MHR API Gateway base URL with a FHIR `transaction` Bundle containing one [MHR DocumentReference](StructureDefinition-mhr-documentreference.html) entry and one [MHR Document Bundle](StructureDefinition-mhr-documentbundle.html) entry.
2. The MHR API Gateway sends the transaction for internal processing.
3. The internal processing layer instigates validation of the submitted DocumentReference against the [MHR DocumentReference](StructureDefinition-mhr-documentreference.html) profile, and of the document Bundle against the [MHR Document Bundle](StructureDefinition-mhr-documentbundle.html) and [MHR Composition](StructureDefinition-mhr-composition.html) profiles.
4. The internal processing layer cross-checks that the submitted DocumentReference metadata (for example `subject`, `type`, `date`, `author`) is consistent with the Composition header metadata in the document Bundle.
5. When validation succeeds, the internal processing layer forwards both resources to the MHR NRS for persistence as a linked pair.
6. The MHR NRS persists the DocumentReference and the document Bundle.
7. The MHR NRS returns the persistence result to the MHR API Gateway.
8. The MHR API Gateway returns a `200 OK` response with a transaction-response Bundle identifying both created resources when the document is successfully created.
9. The alternate path when validation fails, the MHR API Gateway returns an error response to the submitting client with an `OperationOutcome`.

### Inputs

The uploading client **SHALL** send a FHIR `transaction` Bundle in the request body and include the HTTP headers required by the interface.

#### HTTP Method

The uploading client **SHALL** use the `POST` HTTP method to submit the transaction Bundle to the MHR API Gateway base URL.

```
POST <external-base-url>/
```

#### HTTP Headers

Refer to the [HTTP header requirements](header-requirements.html) page for details.

#### Request body

The body **SHALL** contain a `Bundle` resource of type `transaction` with exactly two entries:

* a [MHR DocumentReference](StructureDefinition-mhr-documentreference.html) entry, with `request.method = POST` and `request.url = DocumentReference`.
* a [MHR Document Bundle](StructureDefinition-mhr-documentbundle.html) entry, with `request.method = POST` and `request.url = Bundle`. Its first entry **SHALL** be a `Composition` conforming to the [MHR Composition](StructureDefinition-mhr-composition.html) profile.

The DocumentReference entry's `content.attachment.url` **SHALL** reference the document Bundle entry's `fullUrl` (for example a `urn:uuid:` value), so the gateway can resolve the relationship between the two entries within the transaction.

### Processing

The MHR FHIR API Gateway instigates a validation of the submitted DocumentReference and the document Bundle (including its Composition), including terminology requirements, and cross-checks that the DocumentReference metadata is consistent with the Composition header metadata; this validation and the public response form part of the public API contract.

The MHR FHIR API Gateway's persistence process and the storage-provider response are internal implementation details.

### Outputs

To be confirmed:

On successful creation, the API Gateway **SHALL** return `200 OK` and a transaction-response `Bundle` whose entries each carry a `Location` header for the created DocumentReference and document Bundle.

```HTTP
Location: https://<base>/DocumentReference/<id>/_history/<versionId>
Location: https://<base>/Bundle/<id>/_history/<versionId>
```

On validation or persistence failure, the API Gateway **SHALL** return an appropriate HTTP error status and an `OperationOutcome`. The status-code mapping and failure behavior are to be confirmed. The response **SHALL** describe the issue without exposing internal diagnostics or sensitive information.

### Example

Details to come.
