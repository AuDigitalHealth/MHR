This page describes retrieval of a MedicationRequest (prescription) first-class resource by document ID. For the shared retrieval flow, authorisation, and NRS/document processing details, refer to [MoF FHIR Gateway - Get first-class resource](mofFhirGateway_retrieval_firstclass.html).

### Get Prescription Document
```code
GET /MedicationRequest?patient.identifier=http://ns.electronichealth.net.au/id/hi/ihi/1.0|8003609900420068 
                        &identifier=http://digitalhealth.gov.au/fhir/identifier|mr-456a
```

#### Response

The following is a potential response with most of the content removed to focus on the Bundle searchset response.

```json
{
  "resourceType": "Bundle",
  "id": "b0063b2b-6cde-43f6-a16b-8289834093b3",
  "type": "searchset",
  "entry": [
    {
      "fullUrl": "http://localhost:8000/MedicationRequest/451245",
      "resource": {
        "resourceType": "MedicationRequest",
        "id": "451245",
        "identifier": [
          {
            "system": "http://digitalhealth.gov.au/fhir/identifier",
            "value": "mr-456a"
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

### Retrieve by Resource ID

Retrieval by the resource's own `id` (rather than the document ID held in `resource.identifier`) is out of scope pending further instruction.

```code
GET /MedicationRequest/451245
```

#### Response

The following is a potential response with most of the content removed for brevity.

```json
{
  "resourceType": "MedicationRequest",
  "id": "451245",
  "identifier": [
    {
      "system": "http://digitalhealth.gov.au/fhir/identifier",
      "value": "mr-456a"
    }
  ],
  <___snip___>
}
```
> **Note:** This does not return a Bundle `searchset` but a single resource. In addition, if the document is not found, this returns an OperationOutcome and a HTTP 404 Not Found error. This difference is highlighted to ensure callers understand the different response shape between the two retrieval styles.

### Assumptions
- If multiple matches are found for a single document ID, an error is raised.
