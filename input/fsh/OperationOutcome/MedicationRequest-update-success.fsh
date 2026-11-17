Alias: $hapi-fhir-storage-response-code = https://hapifhir.io/fhir/CodeSystem/hapi-fhir-storage-response-code

Instance: medicationrequest-update-success
InstanceOf: OperationOutcome
Usage: #example
Description: """
Sample successful supersede (conditional update) for a MedicationRequest resource.
"""

* issue.severity = #information
* issue.code = #informational
* issue.details = $hapi-fhir-storage-response-code#SUCCESSFUL_UPDATE "Update succeeded."
* issue.diagnostics = "Successfully updated resource \"MedicationRequest/533003/_history/2\". Took 96ms."
