Instance: mhr-cs-system
InstanceOf: CapabilityStatement
Usage: #definition
Title: "MHR System CapabilityStatement"
Description: """
This resource defines the expected capabilities of the MHR System actor, instantiating both the SHIP Storage Provider and AU eRequesting Server CapabilityStatements.
"""
* version = "0.1.0"
* date = "2025-07-29"
* name = "MHRSystem"
* status = #active
* kind = #instance
* implementation.description = "MHR System Implementation"
* implementation.url = "https://ns.electronichealth.net.au/fhir/r4/metadata"
* implementation.custodian.display = "The Australian Digital Health Agency"
* fhirVersion = #4.0.1
* instantiates[0] = "http://digitalhealth.gov.au/fhir/crss/CapabilityStatement/ship-cs-source"
* instantiates[1] = "http://digitalhealth.gov.au/fhir/crss/CapabilityStatement/ship-cs-storage-provider"


* format[0] = #json
* format[=].extension.url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* format[=].extension.valueCode = #SHALL
* format[+] = #xml
* format[=].extension.url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* format[=].extension.valueCode = #SHALL

* rest.mode = #server

* insert SupportResource(Bundle, #SHALL)
* insert SupportProfile(http://digitalhealth.gov.au/fhir/mhr/StructureDefinition/mhr-documents-by-patient-query-response, #SHALL)
* insert SupportProfile(http://digitalhealth.gov.au/fhir/mhr/StructureDefinition/mhr-fhir-document, #SHALL)


* insert SupportResource(List, #SHALL)
* insert SupportProfile(http://digitalhealth.gov.au/fhir/mhr/StructureDefinition/mhr-document, #SHALL)
* insert SupportOperation(documents-by-patient, http://digitalhealth.gov.au/fhir/mhr/OperationDefinition/mhr-documents-by-patient, Search MHR documents using patient identity, #SHALL)