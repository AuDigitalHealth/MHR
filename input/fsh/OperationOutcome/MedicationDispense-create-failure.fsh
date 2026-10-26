Alias: $hapi-fhir-storage-response-code = https://hapifhir.io/fhir/CodeSystem/hapi-fhir-storage-response-code

Instance: medicationdispense-create-failure
InstanceOf: OperationOutcome
Usage: #example
Description: """
Sample creation failure for a MedicationDispense resource.
"""

* issue.severity = #error
* issue.code = #processing
* issue.diagnostics = "Failed to store the submitted MedicationDispense resource. Details..."