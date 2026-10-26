Alias: $hapi-fhir-storage-response-code = https://hapifhir.io/fhir/CodeSystem/hapi-fhir-storage-response-code

Instance: medicationdispense-create-success
InstanceOf: OperationOutcome
Usage: #example
Description: """
Sample successful creation for a MedicationDispense resource.
"""

* issue.severity = #information
* issue.code = #informational
* issue.details = $hapi-fhir-storage-response-code#SUCCESSFUL_CREATE "Create succeeded."
* issue.diagnostics = "Successfully created resource \"MedicationDispense/0000005/_history/1\". Took 109ms."