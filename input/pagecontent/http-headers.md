{% include table-styles.md %}

### Overview 

This page describes the HTTP headers used by the Health API Gateway. It includes both the headers that the client must include in requests to the gateway, and the headers that the gateway includes in its responses.

### HTTP Request Headers

The following table outlines all HTTP headers required for requests to the MHR FHIR API Gateway:

| Header Name | Requirement | Description |
|-------------|-------------|-------------|
| Accept | Mandatory | Allows the client to specify the content encoding they want for responses. Should be set to `application/fhir+json` or `application/fhir+xml` |
| Content-Type | Mandatory | Allows the client to specify the content encoding of the item they are submitting. Should be set to `application/fhir+json` or `application/fhir+xml` |
| userIDType | Mandatory | HPII or PortalUserIdentifier or LocalSystemIdentifier |
| userID | Mandatory | Unique identifier for the user making the request within the specified userIDType |
| userName | Mandatory | Human-readable name of the user making the request for audit and logging purposes |
| timeStamp | Mandatory | ISO 8601 timestamp indicating when the request was created (e.g., "2026-03-20T14:30:00Z") |
| MessageID | Mandatory | Unique message identifier for request tracking and correlation (UUID format recommended) |

#### Header Examples

```HTTP
Accept: application/fhir+json
Content-Type: application/fhir+json
userIDType: HPI-I
userID: 8003619900041243
userName: John Citizen
timeStamp: 2025-11-03T08:59:16.5899941+10:00
MessageID: urn:uuid:6978558d-6b22-4b36-8aeb-1a1b6a5c5105
```

#### Notes

### Response headers

