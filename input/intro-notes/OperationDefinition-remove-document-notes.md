#### HTTP status response codes

Not defined

#### Example

`POST [base]/Patient/$remove-document`

##### Body

```json
{
  "resourceType": "Parameters",
  "parameter": [
    {
      "name": "patientIdentifier",
      "valueIdentifier": {
        "system": "http://ns.electronichealth.net.au/id/hi/ihi/1.0",
        "value": "8003608833357361"
      }
    },
    {
      "name": "documentId",
      "valueString": "1.2.36.1.2001.1005.58.123456789"
    },
    {
      "name": "removalReason",
      "valueCode": "ElectToRemove"
    }
  ]
}
```

##### Response - success

An OperationOutcome resource is returned with the success message.

```json
{
  "resourceType": "OperationOutcome",
  "issue": [
    {
      "severity": "information",
      "code": "informational",
      "details": {
        "text": "Document 1.2.36.1.2001.1005.54.123456789 was removed."
      }
    }
  ]
}
```

##### Response - error

If a request results in an error, the error message can be obtained from the `issue` array in an OperationOutcome.

```json
TBD
```
