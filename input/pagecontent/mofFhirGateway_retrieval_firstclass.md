{% include table-styles.md %}

{% include status-progress.md status="wip" %}

### Overview

This page describes the common pattern for retrieving first-class FHIR resources from the MHR FHIR Façade. Retrieval is performed using the document ID associated with that resource. Resource-specific pages identify the supported resource type, applicable profile, any resource-specific processing, and examples.

This retrieval pattern, described below, is applied to each supported resource type, with a dedicated page describing any resource-specific examples.

Supported resources include:

1. MedicationRequest - refer to [MoF FHIR Gateway - Get MedicationRequest](mofFhirGateway_retrieval_firstclass_medicationrequest.html)
2. MedicationDispense - refer to [MoF FHIR Gateway - Get MedicationDispense](mofFhirGateway_retrieval_firstclass_medicationdispense.html)

#### Sequence diagram

```mermaid
sequenceDiagram
  autonumber
  participant Client as FHIR Client
  participant Facade as MHR FHIR Façade
  participant Adapter as Adapter
  participant NRS as MoF NRS

  Client->>Facade: GET /<<resource>>?patient.identifier=<IHI>&identifier=<ResourceIdentifier>
  alt Resource exists
    Facade->>Adapter: Retrieve resource
    Adapter->>NRS: Fetch resource
    NRS-->>Adapter: Resource data
    Adapter-->>Facade: Resource data
    Facade-->>Client: 200 OK with Bundle containing the resource
  else Resource not found
    Facade-->>Client: 200 OK with empty Bundle
  end
```

##### Overview of steps

1. The client sends a GET request to the MHR FHIR Façade with the patient identifier and resource identifier.
2. The Façade checks if the resource exists.
3. If the resource exists, the Façade requests the Adapter to retrieve the resource.
4. The Adapter fetches the resource from the MoF NRS.
5. The NRS returns the resource data to the Adapter.
6. The Adapter returns the resource data to the Façade.
7. The Façade responds to the client with a 200 OK status and the resource.
8. If the resource does not exist, the Façade responds to the client with a 404 Not Found status.

### Assumptions

#### Authorisation tokens

The incoming request will need to provide sufficient information to allow the authorisation of the caller. TBD - add reference to the relevant content. 

### Search request

#### Search Request Headers

API search requests support the following HTTP request headers:

| Header	| Value	| Conformance | 
|:----------|:------------|:------------|
| `Authorization` | The Authorization header will carry the TBD  | REQUIRED |
| `Accept` | The Accept header indicates the format of the response the client is able to understand, if set, this must be either application/fhir+json or application/fhir+xml. | OPTIONAL |
| TBD | | |

#### Search Request structure

Search requests to the MoF FHIR Gateway should follow the standard FHIR search conventions. The request URL should include the resource type and any applicable search parameters. For example:

```http
GET /<ResourceType>?[searchParameters]
```

The search parameters supported are as follows:

| Parameter | Description | Type | Conformance |
|:----------|:------------|:------------|:------------|
| `patient.identifier` | The IHI of the patient for whom to retrieve resources. | [token](https://hl7.org/fhir/R4/search.html#token) | REQUIRED |
| `identifier` | The identifier of the specific resource instance. | [token](https://hl7.org/fhir/R4/search.html#token) | REQUIRED |

##### Parameter: `patient.identifier`

The IHI of the patient for whom to retrieve resources. This parameter is required for all search requests.

This **SHALL** take the form of  `<system>|<value>` where:

* `<system>` **SHALL** be the fixed system URI for the IHI identifier `http://ns.electronichealth.net.au/id/hi/ihi/1.0`
* `<value>` is the patient's 16 digit IHI identifier value

An example usage is: 

```HTTP
GET /<ResourceType>?patient.identifier=http://ns.electronichealth.net.au/id/hi/ihi/1.0|8003608333647261
```

###### Parameter: `identifier`

The identifier of the specific resource instance. This parameter is required for all search requests.

This **SHALL** take the form of `<system>|<value>` where:

* `<system>` **SHALL** be the system URI for the identifier - this has yet to be determined
* `<value>` is the actual identifier value.

An example usage is:

```HTTP
GET /<ResourceType>?identifier=http://digitalhealth.gov.au/fhir/identifier|md-123a
```


### Search response

#### Success

A successful execution of the search interaction will:

* return a `200 OK` HTTP status code.
* return a `Bundle` response body of type `searchset`, containing either:
  * `Bundle.total=0` (zero) total value indicating no records matched the search criteria, i.e. an empty `Bundle`.
  * `Bundle.total=1` indicating that one record matched the search criteria, with the matching resources included in the `Bundle.entry` array.

#### Failure

Details to be determined.

There are a number of failure states that can occur when attempting to retrieve a MedicationRequest. These include scenarios where there are inconsistencies between repositories, or authorization issues, or multiple matches for a single document ID.

A failed execution of the search interaction will:

* return an appropriate HTTP error status code.
* return an `OperationOutcome` resource describing the error.
