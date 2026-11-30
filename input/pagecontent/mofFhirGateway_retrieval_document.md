{% include table-styles.md %}

{% include status-progress.md status="wip" %}

### Overview

This page describes the common pattern for retrieving document-style clinical content from the MHR FHIR API Gateway, once it has been located via discovery (see [MHR FHIR API Gateway - Get document list](mofFhirGateway_discovery_document.html)). Retrieval returns the complete, immutable [MHR Document Bundle](StructureDefinition-mhr-documentbundle.html) - a FHIR `Bundle` of type `document` containing the [MHR Composition](StructureDefinition-mhr-composition.html) and the clinical content it indexes.

There are two related retrieval patterns:

1. Retrieve the document Bundle directly, by the identifier of the document Bundle itself.
2. Retrieve the [MHR DocumentReference](StructureDefinition-mhr-documentreference.html) registry entry, then follow `DocumentReference.content.attachment.url` to retrieve the document Bundle it indexes.

#### Sequence diagram

In the following sequence diagram, the retrieval interactions for document-style content is illustrated, showing the flow from the FHIR Client to the MHR FHIR API Gateway, internal processing, and persistence in the MHR National Repository Service (NRS).

```mermaid
sequenceDiagram
  autonumber
  participant Client as FHIR Client
  participant Gateway as MHR API Gateway
  participant Processor as Internal processing layer
  participant NRS as MHR NRS

  Client->>Gateway: GET /Bundle?patient.identifier=<IHI>&identifier=<DocumentIdentifier>
  Gateway->>Processor: Forward request
  alt Document exists
    Processor->>NRS: Fetch document Bundle
    NRS-->>Gateway: Document Bundle data
    Gateway-->>Client: Success response back to client - 200 OK with Bundle containing the document Bundle
  else Document not found
    Gateway-->>Client: Success response back to client - 200 OK with empty Bundle
  end
```

##### Overview of steps

1. The client sends a GET request to the MHR API Gateway for `Bundle` with the patient identifier, document identifier (and any other applicable search parameters) as parameter values.
2. The MHR API Gateway forwards the request to the internal processing layer for further handling.
3. The document Bundle is fetched.
4. If the document exists, it is retrieved from the NRS.
5. The MHR API Gateway responds to the client with a 200 OK status and the document Bundle.
6. If the document does not exist, the MHR API Gateway responds to the client with a 200 OK status and an empty Bundle.

### Assumptions

The submitting client is assumed to have the necessary authentication and authorisation to perform the retrieval operation - refer to [OAuth Developer Guide for Organisation Access to MHR FHIR APIs](OAuth-Developer-Guide.html) for full details.

### Search request

#### Search Request Headers

Refer to the [HTTP header requirements](header-requirements.html) page for details.

#### Search Request structure

Search requests to the MHR FHIR API Gateway should follow the standard FHIR search conventions. For example:

```HTTP
GET /Bundle?[searchParameters]
```

#### Search Parameters

| Parameter | Description | Type | Conformance |
|:----------|:------------|:------------|:------------|
| `patient.identifier` | The IHI of the patient for whom to retrieve the document, in `system\|value` form. | [token](https://hl7.org/fhir/R4/search.html#token) | REQUIRED |
| `identifier` | The business identifier of the document Bundle, in `system\|value` form. | [token](https://hl7.org/fhir/R4/search.html#token) | REQUIRED |

##### Parameter: `patient.identifier`

The IHI of the patient for whom to retrieve the document. This parameter is required for all search requests.

This **SHALL** take the form of `<system>|<value>` where:

* `<system>` **SHALL** be the fixed system URI for the IHI identifier `http://ns.electronichealth.net.au/id/hi/ihi/1.0`
* `<value>` is the patient's 16 digit IHI identifier value

An example usage is:

```HTTP
GET /Bundle?patient.identifier=http://ns.electronichealth.net.au/id/hi/ihi/1.0|8003608833357361
```

##### Parameter: `identifier`

The business identifier of the specific document Bundle instance. This parameter is required for all search requests.

This **SHALL** take the form of `<system>|<value>` where `<value>` is the document Bundle's business identifier value. The applicable identifier system is to be confirmed.

### Alternative retrieval via DocumentReference

Once a [MHR DocumentReference](StructureDefinition-mhr-documentreference.html) has been obtained via discovery, a client **MAY** instead retrieve the document Bundle by following its `content.attachment.url`, for example:

```HTTP
GET /DocumentReference/{id}
```

followed by resolving the `content.attachment.url` value to obtain the referenced [MHR Document Bundle](StructureDefinition-mhr-documentbundle.html).

### Search response

#### Success

A successful execution of the search interaction will:

* return a `200 OK` HTTP status code.
* return a `Bundle` response body of type `searchset`, containing either:
  * `Bundle.total=0` (zero) total value indicating no documents matched the search criteria, i.e. an empty `Bundle`.
  * `Bundle.total=1` indicating that one document matched the search criteria, with the matching document Bundle included in the `Bundle.entry` array.

#### Failure

Details to be determined.

There are a number of failure states that can occur when attempting to retrieve a document. These include scenarios where there are inconsistencies between repositories, or authorization issues, or multiple matches for a single document identifier.

A failed execution of the search interaction will:

* return an appropriate HTTP error status code.
* return an `OperationOutcome` resource describing the error.
