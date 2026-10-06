{% include table-styles.md %}

### Overview

The MHR GetDocumentList transaction is used to find DocumentReference resources that satisfy a set of parameters, in order to discover documents related to a specific patient or context. The result of the query is a FHIR Bundle containing DocumentReference resources that match the query parameters.

This is closely aligned with the [IHE MHD Find Document References pattern](https://profiles.ihe.net/ITI/MHD/ITI-67.html) (from the [IHE Mobile access to Health Documents (MHD)](https://profiles.ihe.net/ITI/MHD/index.html) FHIR Implementation Guide), with some adjustments to align with FHIR search parameters and the structure of the DocumentReference resource. The query parameters supported by this transaction are designed to allow for flexible searching based on various attributes of the documents, such as patient identifier, document type, creation date, and more.

### Actor roles

|Actor|Role|
|-|-|
|[MHR Requester](ActorDefinition-MHRRequester.html)|Client that initiates the GetDocumentList transaction by sending a search request to the MHR system. The MHR Requester is responsible for constructing the search query with appropriate parameters and handling the response from the MHR system.|
|[MHR System](ActorDefinition-MHRSystem.html)|The system that receives the search request from the MHR Requester, processes the query, and returns the matching DocumentReference resources.|

### Preconditions

- the [MHR Requester](ActorDefinition-MHRRequester.html) client will already have authenticated and have a valid access token(s) that can be used to access MHR

### Overall process

- API endpoint is called by the client with search parameters
- the request is passed to adaptor that orchestrates the request and returns a response
- the response is returned to the client

### Find Document References Request Message

This message uses the search method parameterised query to obtain DocumentReference resources from the [MHR System](ActorDefinition-MHRSystem.html).

The [MHR Requester](ActorDefinition-MHRRequester.html) executes an HTTP search against the [MHR System](ActorDefinition-MHRSystem.html) DocumentReference URL. The search target follows the FHIR HTTP specification, addressing the DocumentReference Resource [FHIR http.html]({{site.data.fhir.path}}http.html):

```HTTP
[base]/DocumentReference?<query>
```

The `<query>` represents a series of encoded name-value pairs representing the filter for the query, as specified in Section [Query Search Parameters](mofFhirGateway-getDocumentList.html#query-search-parameters), as well as control parameters to modify the behavior of the [MHR System](ActorDefinition-MHRSystem.html) such as response format, or pagination.

#### Supported DocumentReference search parameters

The [MHR Requester](ActorDefinition-MHRRequester.html) may supply, and the [MHR System](ActorDefinition-MHRSystem.html) shall be capable of processing, all query parameters listed below. All query parameter values shall be appropriately encoded per RFC3986 "percent" encoding rules. Note that percent encoding does restrict the character set to a subset of ASCII characters which is used for encoding all other characters used in the URL.

| Parameter | Type | Cardinality | Definition | Document sharing nomenclature (XDS.b) | Notes |
| :----- | :----- | :----- | :----- | :----- | :----- |
| `patient.identifier` | token | mandatory | The IHI identifier associated with the patient | `$XDSDocumentEntry.PatientId` | Uses FHIR Chaining Parameters methodology |
| `status` | token | mandatory | The status of the DocumentReference Resource | `$XDSDocumentEntry.Status` | Uses short codes: current, superseded **TODO** - add ValueSet link|
| `category` | token | optional | The general classification of the DocumentReference, representing the classCode of the document | `$XDSDocumentEntry.ClassCode` | |
| `contenttype` | token | optional | The MIME type of the document | `$XDSDocumentEntry.MimeType` | |
| `creation` | dateTime | optional | [Custom parameter](https://profiles.ihe.net/ITI/MHD/SearchParameter-DocumentReference-Creation.html) for searching against the referenced document creation time | `$XDSDocumentEntry.CreationTimeFrom` / `$XDSDocumentEntry.CreationTimeTo` | `ge` modifier maps to `CreationTimeFrom`, `lt` modifier maps to `CreationTimeTo` |
| `period` | date | optional | The time of service being documented | `$XDSDocumentEntry.ServiceStartTimeFrom` / `$XDSDocumentEntry.ServiceStartTimeTo` / `$XDSDocumentEntry.ServiceStopTimeFrom` / `$XDSDocumentEntry.ServiceStopTimeTo` | Period search parameter specifies interval overlap. `ge` modifier maps to `ServiceStartTimeFrom/ServiceStopTimeFrom`, `lt` modifier maps to `ServiceStartTimeTo/ServiceStopTimeTo` |
| `type` | token | optional | The specific type of the DocumentReference | `$XDSDocumentEntry.TypeCode` | |

#### Unsupported DocumentReference search parameters

The [MHR System](ActorDefinition-MHRSystem.html) is not required to support search parameters other than those listed above. If the [MHR Requester](ActorDefinition-MHRRequester.html) includes unsupported search parameters in the query, the [MHR System](ActorDefinition-MHRSystem.html) shall ignore those parameters and process the query based on the supported parameters only. The following standard [FHIR DocumentReference search parameters](https://hl7.org/fhir/R4/documentreference.html#search) are examples of parameters that are not supported by the MHR System for this transaction:

| Parameter | Type | Definition | Notes |
| :----- | :----- | :----- | :----- |
| `authenticator` | reference | Who/what authenticated the document|  |
| `author` | string | The given name of the author person |  |
| `custodian` | reference | The organisation which maintains the document | |
| `date` | date |  When the DocumentReference instance itself was created | |
| `description` | string | A brief description of the document | |
| `encounter` | reference | Context of the document content | |
| `event` | token | Main clinical acts documented | |
| `facility` | token |  The kind of facility | |
| `format` | token | The format of the DocumentReference | |
| `identifier` | token | An identifier for the DocumentReference and/or contained document | |
| `language` | token | Human language of the content (BCP-47) | |
| `location` | uri | Uri where the data can be found | |
| `related` | reference | Other identifiers associated with the DocumentReference |  |
| `relatesto` | reference | Target of the relationship |  |
| `relation` | token | replaces, transforms, signs, appends |  |
| `relationship` | composite | Combination of relation and relatesTo |  |
| `security-label` | token | Token specifying the security labels of the document |  |
| `setting` | token |  The specific practice setting |  |
| `subject` | reference | Who/what is the subject of the document |  |

**TODO** - or should queries with unsupported parameters be rejected with an error response instead of ignoring the unsupported parameters?

#### Control parameters

| Parameter | Type | Cardinality | Definition | Notes |
| :----- | :----- | :----- | :----- | :----- |
| `_format` | token | optional | The format of the response bundle | E.g. `application/fhir+json` or `application/fhir+xml` |
| `_count` | number | optional | The maximum number of resources to return in the response bundle | |
| `_sort` | string | optional | The parameter to sort the results by | E.g. `date` or `-date` for descending order |

#### Example request

The following example searches for DocumentReference resources associated with a patient with IHI 8003608833357361, that are of type LOINC code 34133-9 (Summary of episode note), created on or after January 1, 2024, and are currently active:

```HTTP
GET [base]/DocumentReference?patient.identifier=http://ns.electronichealth.net.au/id/hi/ihi/1.0|8003608833357361&type=http://loinc.org|34133-9&creation=ge2024-01-01&status=current&_format=application/fhir+json
```

#### Example Request with Multiple Parameters

The following example searches for DocumentReference resources associated with a patient with IHI 8003608833357361, that are of type LOINC code 34133-9 (Summary of episode note) or 18842-5 (Discharge summary), created between January 1, 2024 and March 31, 2024, and are currently active:

```HTTP
GET [base]/DocumentReference?patient.identifier=http://ns.electronichealth.net.au/id/hi/ihi/1.0|8003608833357361&type=http://loinc.org|34133-9,http://loinc.org|18842-5&creation=ge2024-01-01&creation=le2024-03-31&status=current&_format=application/fhir+json
```

#### Expected actions

The [MHR System](ActorDefinition-MHRSystem.html) shall process the query to discover the DocumentReference entries that match the search parameters given. The [MHR System](ActorDefinition-MHRSystem.html) will query internal data sources, such as the XDS.b registry, to obtain the necessary information to construct the DocumentReference resources that satisfy the query.

### Find Document References Response Message

Based on the query results, the [MHR System](ActorDefinition-MHRSystem.html) will either return an error or success and returns a HTTP Status code appropriate to the processing.

#### Successful response

In the case of a successful query, the [MHR System](ActorDefinition-MHRSystem.html) will return a HTTP status code `200` and a Bundle of type searchset containing the matching DocumentReference resources, or an empty Bundle if no matches are found. Each DocumentReference resource in the Bundle represents a reference to a document within the MHR system that satisfies the search parameters.

The expected response Bundle content is defined by the [MHR Find Document References Response](StructureDefinition-FindDocumentReferencesResponseMessage.html) profile, with an example [here](Bundle-find-documentreferences-response-example.html).

#### Error response

In the case of an error during processing, an appropriate HTTP status code and an OperationOutcome resource shall be returned indicating the nature of the error.
