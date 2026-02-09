Instance: mhr-actor-requester
InstanceOf: ActorDefinition
Title: "MHR Requester"
Usage: #definition
Description: """
A system that discovers and retrieves health information packages from My Health Record. This actor derives its requirements from the SHIP Requester actor.
"""
* status = #draft
* version = "0.1.0"
* type = #system
* name = "MhrRequester"
* documentation = """
- **SHALL** implement all requirements of the SHIP Requester actor.
"""
* capabilities = "http://digitalhealth.gov.au/fhir/mof/CapabilityStatement/mhr-cs-requester"
* derivedFrom[0] = "http://digitalhealth.gov.au/fhir/crss/ActorDefinition/ship-actor-requester"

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
* insert SupportProfile(http://digitalhealth.gov.au/fhir/mof/StructureDefinition/mhr-documents-by-patient-query-response, #SHOULD)
* insert SupportProfile(http://digitalhealth.gov.au/fhir/mof/StructureDefinition/mhr-fhir-document, #SHOULD)


* insert SupportResource(List, #SHALL)
* insert SupportProfile(http://digitalhealth.gov.au/fhir/mof/StructureDefinition/mhr-document, #SHOULD)
* insert SupportOperation(documents-by-patient, http://digitalhealth.gov.au/fhir/mof/OperationDefinition/mhr-documents-by-patient, Search MHR documents using patient identity, #SHOULD)
