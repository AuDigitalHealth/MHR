Instance: mhr-actor-system
InstanceOf: ActorDefinition
Title: "MHR System"
Usage: #definition
Description: """
A system that stores, indexes, and manages health information packages for My Health Record. This actor derives its requirements from the SHIP Storage Provider actor and the AU eRequesting Server actor.
"""
* status = #draft
* version = "0.1.0"
* type = #system
* name = "MhrSystem"
* documentation = """
- **SHALL** implement all requirements of the SHIP Storage Provider actor and the AU eRequesting Server actor.
"""
* capabilities = "http://digitalhealth.gov.au/fhir/mhr/CapabilityStatement/mhr-cs-system"
* derivedFrom[0] = "http://digitalhealth.gov.au/fhir/crss/ActorDefinition/ship-actor-source"
* derivedFrom[1] = "http://digitalhealth.gov.au/fhir/crss/ActorDefinition/ship-actor-storage-provider"