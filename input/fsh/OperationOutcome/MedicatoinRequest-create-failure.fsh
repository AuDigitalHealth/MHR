Alias: $hapi-fhir-storage-response-code = https://hapifhir.io/fhir/CodeSystem/hapi-fhir-storage-response-code

Instance: medicationrequest-create-failure
InstanceOf: OperationOutcome
Usage: #example
* issue.severity = #error
* issue.code = #processing
* issue.diagnostics = "Failed to store the submitted MedicationRequest resource. Details..."