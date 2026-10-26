Instance: mhr-cs-client
InstanceOf: CapabilityStatement
Usage: #definition
Title: "MHR FHIR Client CapabilityStatement"
Description: """
Requirements for an MHR FHIR Client to interact with the MHR FHIR API Gateway.
"""

* version = "26.0.0"
* date = "2026-10-23"
* name = "MHR_FHIR_Client"
* status = #draft
* description = "Requirements for an MHR FHIR Client to interact with the MHR FHIR API Gateway."
* kind = #requirements
* fhirVersion = #4.0.1
* format[0] = #json
* format[=].extension[0].url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* format[=].extension[0].valueCode = #SHALL
* format[+] = #xml
* format[=].extension[0].url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* format[=].extension[0].valueCode = #SHALL

* rest.mode = #client
* rest.documentation = "Requirements for an MHR FHIR Client to interact with the MHR FHIR API Gateway. (`rest.documentation`)"

// =======================================================================================================================================
// MedicationRequest resource interactions
// =======================================================================================================================================

* rest.resource[0].type = #MedicationRequest

* rest.resource[=].supportedProfile[0] = "http://digitalhealth.gov.au/fhir/mhr/StructureDefinition/mhr-medicationrequest"
* rest.resource[=].supportedProfile[=].extension[0].url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.resource[=].supportedProfile[=].extension[0].valueCode = #SHALL

* rest.resource[=].interaction[0].code = #search-type
* rest.resource[=].interaction[0].extension[0].url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.resource[=].interaction[0].extension[0].valueCode = #SHALL
* rest.resource[=].interaction[+].code = #create
* rest.resource[=].interaction[=].extension[0].url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.resource[=].interaction[=].extension[0].valueCode = #SHALL

* rest.resource[=].searchParam[0].name = "patient.identifier"
* rest.resource[=].searchParam[=].type = #token
* rest.resource[=].searchParam[=].documentation = "Patient IHI in system|value form. Required for MedicationRequest retrieval."
* rest.resource[=].searchParam[=].extension[0].url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.resource[=].searchParam[=].extension[0].valueCode = #SHALL

* rest.resource[=].searchParam[+].name = "identifier"
* rest.resource[=].searchParam[=].definition = "http://hl7.org/fhir/SearchParameter/clinical-identifier"
* rest.resource[=].searchParam[=].type = #token
* rest.resource[=].searchParam[=].documentation = "Identifier of the MedicationRequest in system|value form. Required for retrieval."
* rest.resource[=].searchParam[=].extension[0].url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.resource[=].searchParam[=].extension[0].valueCode = #SHALL

// =======================================================================================================================================
// MedicationDispense resource interactions
// =======================================================================================================================================

* rest.resource[0].type = #MedicationDispense

* rest.resource[=].supportedProfile[0] = "http://digitalhealth.gov.au/fhir/mhr/StructureDefinition/mhr-medicationdispense"
* rest.resource[=].supportedProfile[=].extension[0].url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.resource[=].supportedProfile[=].extension[0].valueCode = #SHALL

* rest.resource[=].interaction[0].code = #search-type
* rest.resource[=].interaction[0].extension[0].url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.resource[=].interaction[0].extension[0].valueCode = #SHALL
* rest.resource[=].interaction[+].code = #create
* rest.resource[=].interaction[=].extension[0].url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.resource[=].interaction[=].extension[0].valueCode = #SHALL

* rest.resource[=].searchParam[0].name = "patient.identifier"
* rest.resource[=].searchParam[=].type = #token
* rest.resource[=].searchParam[=].documentation = "Patient IHI in system|value form. Required for MedicationDispense retrieval."
* rest.resource[=].searchParam[=].extension[0].url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.resource[=].searchParam[=].extension[0].valueCode = #SHALL

* rest.resource[=].searchParam[+].name = "identifier"
* rest.resource[=].searchParam[=].definition = "http://hl7.org/fhir/SearchParameter/clinical-identifier"
* rest.resource[=].searchParam[=].type = #token
* rest.resource[=].searchParam[=].documentation = "Identifier of the MedicationDispense in system|value form. Required for retrieval."
* rest.resource[=].searchParam[=].extension[0].url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.resource[=].searchParam[=].extension[0].valueCode = #SHALL
