Instance: mhr-actor-publication-manager
InstanceOf: ActorDefinition
Title: "MHR Publication Manager"
Usage: #definition
Description: """
A system that creates and submits health information packages to My Health Record. This actor derives its requirements from the SHIP Publication Manager actor.
"""
* status = #draft
* version = "0.1.0"
* type = #system
* name = "MhrPublicationManager"
* documentation = """
- **SHALL** implement all requirements of the SHIP Publication Manager actor.
"""
* capabilities = "http://digitalhealth.gov.au/fhir/mhr/CapabilityStatement/mhr-cs-publication-manager"
* derivedFrom[0] = "http://digitalhealth.gov.au/fhir/crss/ActorDefinition/ship-actor-publication-manager"