{% include table-styles.md %}

{% include status-progress.md status="wip" %}

### Overview

This page describes the common pattern for discovering first-class FHIR resources for a patient. Discovery is performed using a standard FHIR search returning a `Bundle` of type `searchset` containing all matching resources for the patient, optionally constrained by a date range. Resource-specific pages identify the supported resource type, applicable profile, any resource-specific processing, and examples.

This discovery pattern, described below, is applied to each supported resource type, with a dedicated page describing any resource-specific examples.

Supported resources include:

1. MedicationRequest - refer to [MHR FHIR API Gateway - Get MedicationRequest list](mofFhirGateway_discovery_firstclass_medicationrequest.html)
2. MedicationDispense - refer to [MHR FHIR API Gateway - Get MedicationDispense list](mofFhirGateway_discovery_firstclass_medicationdispense.html)

#### Sequence diagram

```mermaid
sequenceDiagram
  autonumber
  participant Client as FHIR Client
  participant Gateway as MHR API Gateway
  participant Processor as Internal Processing Layer
  participant NRS as MHR NRS

  Client->>Gateway: GET /<<resource>>?patient.identifier=<IHI>&[dateRange]
  Gateway->>Processor: Forward request
  Processor->>Processor: Determine resources the caller is authorised to access
  alt Matching resources found
    Processor->>NRS: Fetch matching resources
    NRS-->>Gateway: Resource data
    Gateway-->>Client: Success response back to client - 200 OK with Bundle containing the matching resources
  else No matching resources found
    Gateway-->>Client: Success response back to client - 200 OK with empty Bundle
  end
```

##### Overview of steps

1. The client sends a GET request to the MHR API Gateway with the patient identifier and, optionally, a date range as parameter values.
2. The MHR API Gateway forwards the request to the internal processing layer for further handling.
3. The internal processing layer determines which resources the caller is authorised to access for the patient.
4. If matching resources are found, they are retrieved from the NRS.
5. The MHR API Gateway responds to the client with a 200 OK status and a Bundle containing the matching resources.
6. If no matching resources are found, the MHR API Gateway responds to the client with a 200 OK status and an empty Bundle.

### Assumptions

#### Authorisation tokens

The incoming request will need to provide sufficient information to allow the authorisation of the caller. TBD - add reference to the relevant content.

#### Other assumptions

* Patient resources are not returned in the result Bundle.
* There is no pagination in the FHIR API, consistent with the behaviour of the current MHR system. **TBD** - if pagination is required, further requirements and design work is needed.
* If no resources match the search criteria, a `200 OK` response is returned with an empty `Bundle` of type `searchset` (`Bundle.total=0`).

### Search request

#### Search Request Headers

API search requests support the following HTTP request headers:

| Header	| Value	| Conformance | 
|:----------|:------------|:------------|
| `Authorization` | The Authorization header will carry the TBD  | REQUIRED |
| `Accept` | The Accept header indicates the format of the response the client is able to understand, if set, this must be either application/fhir+json or application/fhir+xml. | OPTIONAL |
| TBD | | |

#### Search Request structure

Search requests to the MHR FHIR API Gateway should follow the standard FHIR search conventions. The request URL should include the resource type and any applicable search parameters. For example:

```HTTP
GET /<ResourceType>?[searchParameters]
```

The search parameters supported are as follows:

| Parameter | Description | Type | Conformance |
|:----------|:------------|:------------|:------------|
| `patient.identifier` | The IHI of the patient for whom to list resources. | [token](https://hl7.org/fhir/R4/search.html#token) | REQUIRED |
| A resource-specific date parameter (e.g. `authoredon`) | Constrains the list to resources within a date range, expressed as a pair of `ge`/`lt` prefixed values. **TBD** - what should happen if a date range is not provided - return all matching resources, or default to a limited recent period. | [date](https://hl7.org/fhir/R4/search.html#date) | OPTIONAL |
| `_include` | Resource-specific include parameter to also return related resources, e.g. `MedicationDispense:prescription`. | [string](https://hl7.org/fhir/R4/search.html#string) | OPTIONAL |

##### Parameter: `patient.identifier`

The IHI of the patient for whom to list resources. This parameter is required for all search requests.

This **SHALL** take the form of `<system>|<value>` where:

* `<system>` **SHALL** be the fixed system URI for the IHI identifier `http://ns.electronichealth.net.au/id/hi/ihi/1.0`
* `<value>` is the patient's 16 digit IHI identifier value

An example usage is: 

```HTTP
GET /<ResourceType>?patient.identifier=http://ns.electronichealth.net.au/id/hi/ihi/1.0|8003608333647261
```

### Search response

#### Success

A successful execution of the search interaction will:

* return a `200 OK` HTTP status code.
* return a `Bundle` response body of type `searchset`, containing either:
  * `Bundle.total=0` (zero) indicating no records matched the search criteria, i.e. an empty `Bundle`.
  * `Bundle.total=n` indicating that `n` records matched the search criteria, with the matching resources included in the `Bundle.entry` array.

#### Failure

Details to be determined.

A failed execution of the search interaction will:

* return an appropriate HTTP error status code.
* return an `OperationOutcome` resource describing the error.

