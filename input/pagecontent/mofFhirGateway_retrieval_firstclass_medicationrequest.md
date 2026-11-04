{% include status-progress.md status="wip" %}

### Overview

This page describes retrieval of a MedicationRequest first-class resource by its document ID. For the shared retrieval flow, authorisation, and NRS/document processing details, refer to [MHR FHIR API Gateway - Get first-class resource](mofFhirGateway_retrieval_firstclass.html).

### Prerequisites

- The client must have a valid IHI for the patient.
- The client must have the document ID of the MedicationRequest to be retrieved.
- The client must be authorised to access the MHR FHIR API Gateway.

### Get MedicationRequest API inputs

The `identifier` parameter value is the Business Document Identifier (system `http://ns.electronichealth.net.au/id/document-instance-identifier`) of the MedicationRequest to retrieve, as defined by the [MHR_MedicationRequest](StructureDefinition-mhr-medicationrequest.html) profile.

```HTTP
GET /MedicationRequest?patient.identifier=http://ns.electronichealth.net.au/id/hi/ihi/1.0|8003609900420068 
                        &identifier=http://ns.electronichealth.net.au/id/document-instance-identifier|DOC-2026-00123

Authorization: Bearer <JWT-token>
Content-Type: application/fhir+json
Accept: application/fhir+json
X-Request-Id: c2f1a7e4-5b0d-4f3e-8a6b-9d2e7c1f0a34
MHR-Client-User-Id: user-12345
MHR-Client-Id-Type: HPIO
MHR-Client-Username: Dr. John Smith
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
  "entry": [
    {
      "fullUrl": "http://<baseUrl>/MedicationRequest/451245",
      "resource": {
        "resourceType": "MedicationRequest",
        "id": "451245",
        "identifier": [
          {
            "system": "http://ns.electronichealth.net.au/id/document-instance-identifier",
            "value": "DOC-2026-00123"
          },
          {
            "system": "http://ns.electronichealth.net.au/id/document-set-identifier",
            "value": "SET-2026-45678"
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

#### Success - MedicationRequest is not found

When a MedicationRequest matching the specified patient identifier and document ID is not found, the API returns a Bundle of type `searchset` containing no matching resources. A response of `200 OK` is still returned as the search interaction was successfully executed.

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
