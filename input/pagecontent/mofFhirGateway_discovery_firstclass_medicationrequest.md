{% include table-styles.md %}

{% include status-progress.md status="wip" %}

### Overview

This page describes discovery (listing) of MedicationRequest first-class resources for a patient, optionally constrained by a date range. For the shared discovery flow, authorisation, and NRS/document processing details, refer to [MHR FHIR API Gateway - Get first-class resources list](mofFhirGateway_discovery_firstclass.html).

### Prerequisites

- The client must have a valid IHI for the patient.
- The client must be authorised to access the MHR FHIR API Gateway.

### Get MedicationRequest list API inputs

#### Search parameters

The [MHR FHIR API Gateway - Get first-class resources list](mofFhirGateway_discovery_firstclass.html) page describes the common search parameters that can be used when retrieving first-class resources, including `patient.identifier`.

Additional search parameters for MedicationRequest include:

| Parameter | Description | Type | Conformance |
|:----------|:------------|:------------|:------------|
| `authoredon`| The date the medication request was authored. Can only be used with the prefixes `gt`, `lt`, `ge`, or `le` (no other prefixes permitted). | [date](https://hl7.org/fhir/R4/search.html#date) | OPTIONAL |

#### Example: All available MedicationRequest resources

The following below illustrates an example of a GET request to retrieve a list of all available MedicationRequest resources for a specific patient.

```HTTP
GET /MedicationRequest?patient.identifier=http://ns.electronichealth.net.au/id/hi/ihi/1.0|8003609900420068 
```

> **TBD** What should happen if a date range is not provided? Return all matching resources, or default to the past 'n' months.

#### Example: MedicationRequest resources within a date range

The following below illustrates an example of a GET request to retrieve a list of MedicationRequest resources for the same patient, that were authored between the date range of 1 January 2026 and 1 June 2026.

```HTTP
GET /MedicationRequest?patient.identifier=http://ns.electronichealth.net.au/id/hi/ihi/1.0|8003609900420068 
                        &authoredon=ge2026-01-01
                        &authoredon=lt2026-06-01
```

### API response

#### Success - matching MedicationRequest resources found

When one or more MedicationRequest resources matching the specified patient identifier and date range are found, the API returns a Bundle of type `searchset` containing the matching resource(s). The following is a potential response with most of the content removed to focus on the Bundle searchset response.

```HTTP
200 OK
```

```json
{
  "resourceType": "Bundle",
  "type": "searchset",
  "total": 2,
  "entry": [
    {
      "fullUrl": "http://<baseUrl>/MedicationRequest/447784",
      "resource": {
        "resourceType": "MedicationRequest",
        "id": "447784",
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
            "value": "2.25.654167167191398137697"
          },
          {
            "type": {
              "coding": [
                {
                  "system": "http://terminology.hl7.org.au/CodeSystem/v2-0203",
                  "code": "ISI",
                  "display": "Information Set Identifier"
                }
              ]
            },
            "system": "http://ns.electronichealth.net.au/id/information-set-identifier",
            "value": "2.25.654167167191398137698"
          }
        ],
        <___ TRUNCATED FOR BREVITY ___>
      },
      "search": {
        "mode": "match"
      }
    },
    {
      "fullUrl": "http://<baseUrl>/MedicationRequest/447789",
      "resource": {
        "resourceType": "MedicationRequest",
        "id": "447789",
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
            "value": "2.25.12336700598455765556474351659180321001"
          },
          {
            "type": {
              "coding": [
                {
                  "system": "http://terminology.hl7.org.au/CodeSystem/v2-0203",
                  "code": "ISI",
                  "display": "Information Set Identifier"
                }
              ]
            },
            "system": "http://ns.electronichealth.net.au/id/information-set-identifier",
            "value": "2.25.12336700598455765556474351659180321002"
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

#### Success - no MedicationRequest resources found

When no MedicationRequest resources match the specified patient identifier and date range, the API returns a Bundle of type `searchset` containing no matching resources. A response of `200 OK` is still returned as the search interaction was successfully executed.

```HTTP
200 OK
```

```json
{
  "resourceType": "Bundle",
  "type": "searchset",
  "total": 0
}
```

#### Failure

If an error is encountered during processing, an OperationOutcome response is returned to the caller. Details to come.
