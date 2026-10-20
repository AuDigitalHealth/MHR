Alias: $java-core-messageId = http://hl7.org/fhir/java-core-messageId

Instance: medicationrequest-validate-failure
InstanceOf: OperationOutcome
Usage: #example
Description: """
Sample validation failure for a MedicationRequest resource.
"""

* issue[0].severity = #error
* issue[=].code = #processing
* issue[=].details = $java-core-messageId#Terminology_PassThrough_TX_Message
* issue[=].diagnostics = "Unknown code 'inactive' in the CodeSystem 'http://hl7.org/fhir/CodeSystem/medicationrequest-status' version '4.0.1'"
* issue[=].location[0] = "MedicationRequest.status"
* issue[=].location[+] = "Line[177] Col[23]"
* issue[=].expression = "MedicationRequest.status"
* issue[+].severity = #error
* issue[=].code = #processing
* issue[=].details = $java-core-messageId#Validation_VAL_Profile_Minimum
* issue[=].diagnostics = "MedicationRequest.subject: minimum required = 1, but only found 0 (from http://hl7.org/fhir/StructureDefinition/MedicationRequest|4.0.1)"
* issue[=].location[0] = "MedicationRequest"
* issue[=].location[+] = "Line[1] Col[2]"
* issue[=].expression = "MedicationRequest"