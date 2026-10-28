{% include status-progress.md status="wip" %}

### Overview

This page describes discovery (listing) of MedicationRequest first-class resources for a patient, optionally constrained by a date range. For the shared discovery flow, authorisation, and NRS/document processing details, refer to [MHR FHIR API Gateway - Get first-class resources list](mofFhirGateway_discovery_firstclass.html).

### Prerequisites

- The client must have a valid IHI for the patient.
- The client must be authorised to access the MHR FHIR API Gateway.

### Get MedicationRequest list API inputs

```HTTP
GET /MedicationRequest?patient.identifier=http://ns.electronichealth.net.au/id/hi/ihi/1.0|8003609900420068 
                        &authoredon=ge2026-01-01
                        &authoredon=lt2026-06-01
```

> **TBD** What should happen if a date range is not provided? Return all matching resources, or default to the past 'n' months.

### API response

#### Success - matching MedicationRequest resources found

When one or more MedicationRequest resources matching the specified patient identifier and date range are found, the API returns a Bundle of type `searchset` containing the matching resources. The following is a potential response with most of the content removed to focus on the Bundle searchset response.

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
            "type": { "text": "Document Identifier" },
            "system": "http://ns.electronichealth.net.au/id/document-instance-identifier",
            "value": "DOC-2026-00123"
          },
          {
            "type": { "text": "Set Identifier" },
            "system": "http://ns.electronichealth.net.au/id/document-set-identifier",
            "value": "SET-2026-45678"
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
            "type": { "text": "Document Identifier" },
            "system": "http://ns.electronichealth.net.au/id/document-instance-identifier",
            "value": "DOC-2026-00456"
          },
          {
            "type": { "text": "Set Identifier" },
            "system": "http://ns.electronichealth.net.au/id/document-set-identifier",
            "value": "SET-2026-78901"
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

These have not been fully determined and documented at this stage.
