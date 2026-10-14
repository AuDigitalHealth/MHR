### Overview

This API flow describes the process by which a client application uploads a `MedicationRequest` resource to the MHR FHIR Façade for storage within the My Health Record system. The flow covers the submission of the resource, its validation against the relevant profile and terminology requirements, and the subsequent storage of the resource along with its associated `DocumentReference` and `Provenance` resources. Both successful and failed outcomes are described for each stage of processing.

### Assumptions

The submitting client is assumed to have the necessary authentication and authorisation to perform the upload operation. TODO - add reference to the relevant content

### Inputs

The uploading client **SHALL** include the necessary HTTP headers and provide a valid `MedicationRequest` resource in the request body.

#### HTTP Headers

TODO - add details about the expected headers

Exact header requirements for the request are yet to be determined.

```HTTP
POST <base>/MedicationRequest
header
```

#### HTTP Body

The HTTP request body **SHALL** contain a single instance of MedicationRequest that conforms to the [Common_MedicationRequest](StructureDefinition-common-medicationrequest.html) profile. For example:

{% fragment MedicationRequest/medicationrequest-lipitor-example-1 JSON %}

### Internal processing

#### 1. Instance validation

After receiving the `MedicationRequest` resource, the MHR FHIR Façade **SHALL** instigate a validation of the `MedicationRequest` resource against the above profile, including terminology. The possible outcomes are:

##### Successful validation

The `MedicationRequest` resource is valid (i.e. no validation errors are raised) and can proceed to storage.

##### Failed validation

TODO - this step requires validation with MoF architects/engineers

The `MedicationRequest` resource is invalid (i.e. validation errors are raised) and an `OperationOutcome` resource **SHALL** be included in the response body back to the submitting client, with a description of the validation errors.

```HTTP
HTTP/1.1 200 OK
Content-Type: application/fhir+json
```

An example of an `OperationOutcome` resource returned with 2 validation errors - the mandatory `subject` element is missing and an unknown code is used for the `status` element.

{% fragment OperationOutcome/medicationrequest-validate-failure JSON %}

#### 2. Storage

The `MedicationRequest` resource will be submitted for storage within a system-generated Bundle of type transaction, along with associated `DocumentReference` and `Provenance` resources. Note that the contained `Medication` resource within the `MedicationRequest` is not separately persisted.

##### Successful storage

The `MedicationRequest` resource, along with associated `DocumentReference` and `Provenance` resources, has been successfully stored. The response to the submitting client **SHALL** include a `201 Created` HTTP status code, a Location header and the following `OperationOutcome` resource.

```HTTP
HTTP/1.1 201 Created
Location: https://<base>/MedicationRequest/533003/_history/1
```

{% fragment OperationOutcome/medicationrequest-create-success JSON %}

##### Failed storage

TODO - this step requires validation with MoF architects/engineers

If the storage operation fails, the response to the submitting client **SHALL** include an appropriate HTTP error status code and an `OperationOutcome` resource describing the failure.

```HTTP
HTTP/1.1 500 Internal Server Error
Content-Type: application/fhir+json
```

{% fragment OperationOutcome/medicationrequest-create-failure JSON %}

