Instance: mhr-cs-gateway
InstanceOf: CapabilityStatement
Usage: #definition
Title: "MHR FHIR API Gateway CapabilityStatement"
Description: """
API interactions exposed by the MHR FHIR API Gateway.
"""
* version = "26.0.0"
* date = "2026-10-23"
* name = "MHR_FHIR_API_Gateway"
* status = #draft
* description = "API interactions exposed by the MHR FHIR API Gateway."
* kind = #capability
* software.name = "MHR FHIR API Gateway"
* fhirVersion = #4.0.1
* format[0] = #json
* format[=].extension[0].url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* format[=].extension[0].valueCode = #SHALL
* format[+] = #xml
* format[=].extension[0].url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* format[=].extension[0].valueCode = #SHALL

// Supporting Implementation Guides
* implementationGuide[0] = "http://hl7.org.au/fhir/ImplementationGuide/hl7.fhir.au.base"
* implementationGuide[=].extension[0].url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* implementationGuide[=].extension[0].valueCode = #SHALL
* implementationGuide[+] = "http://hl7.org.au/fhir/core/ImplementationGuide/hl7.fhir.au.core"
* implementationGuide[=].extension[0].url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* implementationGuide[=].extension[0].valueCode = #SHALL

* rest.mode = #server
* rest.documentation = "API interactions exposed by the MHR FHIR API Gateway. (`rest.documentation`)"
* rest.security.description = "Security configuration for the MHR FHIR API Gateway. (`rest.security.description`)"
* rest.security.extension[0].url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.security.extension[0].valueCode = #SHALL

// =======================================================================================================================================
// MedicationRequest resource interactions for the MHR FHIR Client

* rest.resource[0].type = #MedicationRequest
* rest.resource[=].supportedProfile[0] = "http://digitalhealth.gov.au/fhir/mhr/StructureDefinition/common-medicationrequest"
* rest.resource[=].supportedProfile[=].extension[0].url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.resource[=].supportedProfile[=].extension[0].valueCode = #SHALL

* rest.resource[=].documentation = "Search and upload interactions for MedicationRequest resources. (`rest.resource.documentation`)"

* rest.resource[=].interaction[0].code = #search-type
* rest.resource[=].interaction[0].documentation = "Search for MedicationRequest resources. (`rest.resource.interaction.documentation`)"
* rest.resource[=].interaction[0].extension[0].url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.resource[=].interaction[0].extension[0].valueCode = #SHALL

* rest.resource[=].interaction[+].code = #create
* rest.resource[=].interaction[=].documentation = "Create a new MedicationRequest resource. (`rest.resource.interaction.documentation`)"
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
