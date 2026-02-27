Instance: mhr-cs-publication-manager
InstanceOf: CapabilityStatement
Usage: #definition
Title: "MHR Publication Manager CapabilityStatement"
Description: """
This resource defines the expected capabilities of the MHR Publication Manager actor, instantiating the SHIP Publication Manager CapabilityStatement.
"""
* version = "0.1.0"
* date = "2025-07-29"
* name = "MhrPublicationManager"
* status = #draft
* kind = #requirements
* fhirVersion = #4.0.1
* instantiates = "http://digitalhealth.gov.au/fhir/crss/CapabilityStatement/ship-cs-publication-manager"

* format[0] = #json
* format[=].extension.url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* format[=].extension.valueCode = #SHALL
* format[+] = #xml
* format[=].extension.url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* format[=].extension.valueCode = #SHOULD

* rest.mode = #client

* insert SupportResource(List, #SHALL)
* insert SupportProfile(http://example.org/StructureDefinition/MhrDischargeSummary, #SHALL)