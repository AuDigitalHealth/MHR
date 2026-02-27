Instance: mhr-cs-requester
InstanceOf: CapabilityStatement
Usage: #definition
Title: "MHR Requester CapabilityStatement"
Description: """
This resource defines the expected capabilities of the MHR Requester actor, instantiating the SHIP Requester CapabilityStatement.
"""
* version = "0.1.0"
* date = "2025-07-29"
* name = "MHRRequester"
* status = #draft
* kind = #requirements
* fhirVersion = #4.0.1
* instantiates = "http://digitalhealth.gov.au/fhir/crss/CapabilityStatement/ship-cs-requester"

* format[0] = #json
* format[=].extension.url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* format[=].extension.valueCode = #SHALL
* format[+] = #xml
* format[=].extension.url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* format[=].extension.valueCode = #SHOULD

* rest.mode = #client

* insert SupportResource(Bundle, #SHALL)
* insert SupportProfile(http://digitalhealth.gov.au/fhir/mhr/StructureDefinition/mhr-documents-by-patient-query-response, #SHOULD)
* insert SupportProfile(http://digitalhealth.gov.au/fhir/mhr/StructureDefinition/mhr-fhir-document, #SHOULD)


* insert SupportResource(List, #SHALL)
* insert SupportProfile(http://digitalhealth.gov.au/fhir/mhr/StructureDefinition/mhr-document, #SHOULD)
* insert SupportOperation(documents-by-patient, http://digitalhealth.gov.au/fhir/mhr/OperationDefinition/mhr-documents-by-patient, Search MHR documents using patient identity, #SHOULD)
