Alias: $hapi-fhir-storage-response-code = https://hapifhir.io/fhir/CodeSystem/hapi-fhir-storage-response-code

Instance: medicationrequest-create-success
InstanceOf: OperationOutcome
Usage: #example
Description: """
Sample successful creation for a MedicationRequest resource.
"""

* issue.severity = #information
* issue.code = #informational
* issue.details = $hapi-fhir-storage-response-code#SUCCESSFUL_CREATE "Create succeeded."
* issue.diagnostics = "Successfully created resource \"MedicationRequest/533003/_history/1\". Took 108ms."