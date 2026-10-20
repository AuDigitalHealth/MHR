Instance: mhr-fhir-client
InstanceOf: ActorDefinition
Title: "MHR FHIR Client"
Usage: #definition
Description: """
An external client system that submits requests to the MHR FHIR API Gateway.
"""
* status = #draft
* type = #system
* name = "MHR_FHIR_Client"
* capabilities = "http://digitalhealth.gov.au/fhir/mhr/CapabilityStatement/mhr-cs-client"
* documentation = """
The client initiates authorised FHIR requests to the MHR FHIR API Gateway. Initial interactions include discovering available clinical content, retrieving documents or supported first-class resources, and submitting documents or supported first-class resources.
"""
