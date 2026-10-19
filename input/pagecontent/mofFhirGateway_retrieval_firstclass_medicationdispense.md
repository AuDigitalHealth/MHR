{% include status-progress.md status="wip" %}

This page describes retrieval of a MedicationDispense (dispense) first-class resource by document ID. For the shared retrieval flow, authorisation, and NRS/document processing details, refer to [MoF FHIR Gateway - Get first-class resource](mofFhirGateway_retrieval_firstclass.html).

### Get Dispense Document
```code
GET /MedicationDispense?patient.identifier=http://ns.electronichealth.net.au/id/hi/ihi/1.0|8003609900420068 
                        &identifier=http://digitalhealth.gov.au/fhir/identifier|md-123a
```

#### Response

The following is a potential response with most of the content removed to focus on the Bundle searchset response.

```json
{
  "resourceType": "Bundle",
  "id": "d1174e0a-7f3b-4e1c-9f3a-1e2b3c4d5e6f",
  "type": "searchset",
  "entry": [
    {
      "fullUrl": "http://localhost:8000/MedicationDispense/530852",
      "resource": {
        "resourceType": "MedicationDispense",
        "id": "530852",
        "identifier": [
          {
            "system": "http://digitalhealth.gov.au/fhir/identifier",
            "value": "md-123a"
          }
        ],
        <___snip___>
      },
      "search": {
        "mode": "match"
      }
    }
  ]
}
```
> **Assumption:** If the document is not found, an empty Bundle is returned with a HTTP Status code of 200 OK.

> **Assumption:** If the document is present in the RLS but not in the NRS, an OperationOutcome is returned to the caller and an error is raised internally, as this indicates an inconsistency between the repositories that needs to be rectified.

### Assumptions
- If multiple matches are found for a single document ID, an error is raised.
