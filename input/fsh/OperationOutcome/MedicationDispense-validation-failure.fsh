Alias: $java-core-messageId = http://hl7.org/fhir/java-core-messageId

Instance: medicationdispense-validate-failure
InstanceOf: OperationOutcome
Usage: #example
Description: """
Sample validation failure for a MedicationDispense resource.
"""

* issue[0].severity = #error
* issue[=].code = #processing
* issue[=].details = $java-core-messageId#Terminology_PassThrough_TX_Message
* issue[=].diagnostics = "Unknown code 'inprogress' in the CodeSystem 'http://terminology.hl7.org/CodeSystem/medicationdispense-status' version '4.0.1'"
* issue[=].location[0] = "MedicationDispense.status"
* issue[=].location[+] = "Line[177] Col[23]"
* issue[=].expression = "MedicationDispense.status"
* issue[+].severity = #error
* issue[=].code = #processing
* issue[=].details = $java-core-messageId#Validation_VAL_Profile_Minimum
* issue[=].diagnostics = "MedicationDispense.subject: minimum required = 1, but only found 0 (from http://hl7.org/fhir/StructureDefinition/MedicationDispense|4.0.1)"
* issue[=].location[0] = "MedicationDispense"
* issue[=].location[+] = "Line[1] Col[2]"
* issue[=].expression = "MedicationDispense"