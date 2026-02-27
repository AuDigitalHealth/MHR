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
* capabilities = "http://digitalhealth.gov.au/fhir/mhr/CapabilityStatement/mhr-cs-requester"
* derivedFrom[0] = "http://digitalhealth.gov.au/fhir/crss/ActorDefinition/ship-actor-requester"