### Overview

### Assumptions

The submitting client is assumed to have the necessary authentication and authorisation to perform the upload operation.

### Inputs

The uploading client **SHALL** include the necessary HTTP headers and provide a valid `MedicationRequest` resource in the request body.

#### HTTP Headers

Exact header requirements for the request are yet to be determined.

```HTTP
POST <base>/MedicationRequest
header
```

#### HTTP Body

The HTTP request body **SHALL** contain an instance of MedicationRequest that conforms to the [Common_MedicationRequest](StructureDefinition-common-medicationrequest.html) profile.

{% fragment MedicationRequest/medicationrequest-lipitor-example-1 JSON %}

### Internal processing

#### 1. Instance validation

After receiving the `MedicationRequest` resource, the MoF Façade **SHALL** instigate a validation of the `MedicationRequest` resource against the above profile, including terminology. The possible outcomes are:

##### Successful validation

The `MedicationRequest` resource is valid (i.e. no validation errors are raised) and can proceed to storage.

##### Failed validation

The `MedicationRequest` resource is invalid (i.e. validation errors are raised) and an `OperationOutcome` resource **SHALL** be included in the response body back to the submitting client, with a description of the validation errors. 

```json
{
  "resourceType": "OperationOutcome",
  "issue": [
    {
      "severity": "error",
      "code": "invalid",
      "diagnostics": "Validation errors occurred in the submitted MedicationRequest resource. Details..."
    }
  ]
}
```

#### 2. Storage

The `MedicationRequest` resource will be submitted for storage within a system-generated Bundle of type transaction, along with associated `DocumentReference` and `Provenance` resources.

##### Successful storage

The `MedicationRequest` resource, along with associated `DocumentReference` and `Provenance` resources, has been successfully stored. The response to the submitting client **SHALL** include a `200 OK` HTTP status code and the following `OperationOutcome` resource.

```json
{
  "resourceType": "OperationOutcome",
  "issue": [
    {
      "severity": "information",
      "code": "informational",
      "details": {
      "coding": [ 
        {
        "system": "https://hapifhir.io/fhir/CodeSystem/hapi-fhir-storage-response-code",
        "code": "SUCCESSFUL_CREATE",
        "display": "Create succeeded."
        } 
      ]
    },
      "diagnostics": "Successfully created resource \"MedicationRequest/533003/_history/1\". Took 108ms."
    }
  ]
}
```

##### Failed storage

If the storage operation fails, the response to the submitting client **SHALL** include an appropriate HTTP error status code and an `OperationOutcome` resource describing the failure.

```json
{
  "resourceType": "OperationOutcome",
  "issue": [
    {
      "severity": "error",
      "code": "processing",
      "diagnostics": "Failed to store the submitted MedicationRequest resource. Details..."
    }
  ]
}
```

