{% include status-progress.md status="wip" %}

### Overview

This page describes discovery (listing) of MedicationDispense first-class resources for a patient, optionally constrained by a date range. For the shared discovery flow, authorisation, and NRS/document processing details, refer to [MHR FHIR API Gateway - Get first-class resources list](mofFhirGateway_discovery_firstclass.html).

### Prerequisites

- The client must have a valid IHI for the patient.
- The client must be authorised to access the MHR FHIR API Gateway.

### Get MedicationDispense list API inputs

```HTTP
GET /MedicationDispense?patient.identifier=http://ns.electronichealth.net.au/id/hi/ihi/1.0|8003609900420068 
                        &whenhandedover=ge2026-01-01
                        &whenhandedover=lt2026-06-01
```

> **TBD** What should happen if a date range is not provided? Return all matching resources, or default to the past 'n' months.

### Get MedicationDispense list with included authorising prescriptions

The client can also request the matching MedicationRequest resources that authorised each returned MedicationDispense, using the `_include=MedicationDispense:prescription` search parameter.

```HTTP
GET /MedicationDispense?patient.identifier=http://ns.electronichealth.net.au/id/hi/ihi/1.0|8003609900420068 
                        &whenhandedover=ge2026-01-01
                        &whenhandedover=lt2026-06-01
                        &_include=MedicationDispense:prescription
```

When this parameter is supplied, the matching MedicationDispense resources are returned with a `search.mode` of `match`, and any corresponding authorising MedicationRequest resources are returned with a `search.mode` of `include`. The following is a potential response with most of the content removed to focus on the Bundle searchset response.

```HTTP
200 OK
```

```json
{
  "resourceType": "Bundle",
  "type": "searchset",
  "entry": [
    {
      "fullUrl": "http://<baseUrl>/MedicationDispense/530852",
      "resource": {
        "resourceType": "MedicationDispense",
        "id": "530852",
        "authorizingPrescription": [
          {
            "reference": "MedicationRequest/451245"
          }
        ],
        <___ TRUNCATED FOR BREVITY ___>
      },
      "search": {
        "mode": "match"
      }
    },
    {
      "fullUrl": "http://<baseUrl>/MedicationRequest/451245",
      "resource": {
        "resourceType": "MedicationRequest",
        "id": "451245",
        <___ TRUNCATED FOR BREVITY ___>
      },
      "search": {
        "mode": "include"
      }
    }
  ]
}
```

### API response

#### Success - matching MedicationDispense resources found

When one or more MedicationDispense resources matching the specified patient identifier and date range are found, the API returns a Bundle of type `searchset` containing the matching resources. The following is a potential response with most of the content removed to focus on the Bundle searchset response.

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
      "fullUrl": "http://<baseUrl>/MedicationDispense/530852",
      "resource": {
        "resourceType": "MedicationDispense",
        "id": "530852",
        "identifier": [
          {
            "system": "http://digitalhealth.gov.au/fhir/identifier",
            "value": "md-123"
          }
        ],
        <___ TRUNCATED FOR BREVITY ___>
      },
      "search": {
        "mode": "match"
      }
    },
    {
      "fullUrl": "http://<baseUrl>/MedicationDispense/530851",
      "resource": {
        "resourceType": "MedicationDispense",
        "id": "530851",
        "identifier": [
          {
            "system": "http://digitalhealth.gov.au/fhir/identifier",
            "value": "md-456"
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

#### Success - no MedicationDispense resources found

When no MedicationDispense resources match the specified patient identifier and date range, the API returns a Bundle of type `searchset` containing no matching resources. A response of `200 OK` is still returned as the search interaction was successfully executed.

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

These have not been fully determined and documented at this stage.
