{% include table-styles.md %}

{% include status-progress.md status="wip" %}

### Overview

This page describes retrieval of a MedicationRequest first-class resource by its document ID. For the shared retrieval flow, authorisation, and NRS/document processing details, refer to [MHR FHIR API Gateway - Get first-class resource](mofFhirGateway_retrieval_firstclass.html).

### Prerequisites

- The client must have a valid IHI for the patient.
- The client must have the document ID of the MedicationRequest to be retrieved.
- The client must be authorised to access the MHR FHIR API Gateway.

### Get MedicationRequest API inputs

The `identifier` parameter value is the Business Document Identifier (system `http://ns.electronichealth.net.au/id/information-instance-identifier`) of the MedicationRequest to retrieve, as defined by the [MHR_MedicationRequest](StructureDefinition-mhr-medicationrequest.html) profile.

```HTTP
GET /MedicationRequest?patient.identifier=http://ns.electronichealth.net.au/id/hi/ihi/1.0|8003609900420068 
                        &identifier=http://ns.electronichealth.net.au/id/information-instance-identifier|DOC-2026-00123

Authorization: Bearer <JWT-token>
Content-Type: application/fhir+json
Accept: application/fhir+json
X-Request-Id: c2f1a7e4-5b0d-4f3e-8a6b-9d2e7c1f0a34
MHR-Client-User-Id: user-12345
MHR-Client-Id-Type: HPIO
MHR-Client-Username: Dr. John Smith
```

### Resource specific Search Parameters

In addition to the common search parameters described on the [MHR FHIR API Gateway - Get first-class resource](mofFhirGateway_retrieval_firstclass.html) page, MedicationRequest retrieval supports the following resource-specific parameter:

| Parameter | Description | Type | Conformance |
|:----------|:------------|:------------|:------------|
| `authoredon` | One or two date bounds for list retrieval. | [date](https://hl7.org/fhir/R4/search.html#date) | OPTIONAL |

##### Parameter: `authoredon`

Each value **SHALL** match the regular expression `^(gt\|lt\|ge\|le)?[0-9]{4}-[0-9]{2}-[0-9]{2}$`, i.e. an optional comparator prefix (`gt`, `lt`, `ge`, `le`) followed by a date in `YYYY-MM-DD` form.

The `authoredon` parameter **MAY** be repeated, up to a maximum of two occurrences, to bound a date range (a lower bound using `ge`/`gt` and an upper bound using `le`/`lt`).

An example usage bounding the authored date between 1 January 2026 and 1 June 2026 is:

```HTTP
GET /MedicationRequest?patient.identifier=http://ns.electronichealth.net.au/id/hi/ihi/1.0|8003609900420068 
                        &identifier=http://ns.electronichealth.net.au/id/information-instance-identifier|DOC-2026-00123
                        &authoredon=ge2026-01-01
                        &authoredon=lt2026-06-01
```

An example usage retrieving MedicationRequest resources authored on or after 1 January 2026 (lower bound only) is:

```HTTP
GET /MedicationRequest?patient.identifier=http://ns.electronichealth.net.au/id/hi/ihi/1.0|8003609900420068 
                        &identifier=http://ns.electronichealth.net.au/id/information-instance-identifier|DOC-2026-00123
                        &authoredon=ge2026-01-01
```

An example usage retrieving MedicationRequest resources authored before 1 June 2026 (upper bound only) is:

```HTTP
GET /MedicationRequest?patient.identifier=http://ns.electronichealth.net.au/id/hi/ihi/1.0|8003609900420068 
                        &identifier=http://ns.electronichealth.net.au/id/information-instance-identifier|DOC-2026-00123
                        &authoredon=lt2026-06-01
```

### API response

#### Success - MedicationRequest is found

When a MedicationRequest matching the specified patient identifier and document ID is found, the API returns a Bundle of type `searchset` containing the matching resource. The following is a potential response with most of the content removed to focus on the Bundle searchset response.

```HTTP
200 OK
```

```json
{
  "resourceType": "Bundle",
  "type": "searchset",
  "total": 1,
  "link": [
    {
      "relation": "self",
      "url": "http://<baseUrl>/MedicationRequest?patient.identifier=http://ns.electronichealth.net.au/id/hi/ihi/1.0|8003609900420068&identifier=http://ns.electronichealth.net.au/id/information-instance-identifier|DOC-2026-00123&authoredon=ge2026-01-01&authoredon=lt2026-06-01"
    }
  ],
  "entry": [
    {
      "fullUrl": "http://<baseUrl>/MedicationRequest/451245",
      "resource": {
        "resourceType": "MedicationRequest",
        "id": "451245",
        "identifier": [
          {
            "type": {
              "coding": [
                {
                  "system": "http://terminology.hl7.org.au/CodeSystem/v2-0203",
                  "code": "III",
                  "display": "Information Instance Identifier"
                }
              ]
            },
            "system": "http://ns.electronichealth.net.au/id/information-instance-identifier",
            "value": "1.2.36.1.2001.1005.52.20260112.1"
          }
        ],
        <___ TRUNCATED FOR BREVITY ___>
      },
      "search": {
        "mode": "match"
      }
    }
  ]
}
```

The `self` link echoes the request URL (including the query string) exactly as submitted by the client, not a canonicalized form.

#### Success - MedicationRequest is not found

When a MedicationRequest matching the specified patient identifier and document ID is not found, the API returns a Bundle of type `searchset` containing no matching resources. A response of `200 OK` is still returned as the search interaction was successfully executed.

```HTTP
200 OK
```

```json
{
  "resourceType": "Bundle",
  "type": "searchset",
  "total": 0,
  "link": [
    {
      "relation": "self",
      "url": "http://<baseUrl>/MedicationRequest?patient.identifier=http://ns.electronichealth.net.au/id/hi/ihi/1.0|8003609900420068&identifier=http://ns.electronichealth.net.au/id/information-instance-identifier|DOC-2026-00123&authoredon=ge2026-01-01&authoredon=lt2026-06-01"
    }
  ]
}
```

As above, the `self` link echoes the request URL (including the query string) exactly as submitted by the client.

#### Failure

These have not been fully determined and documented at this stage.
