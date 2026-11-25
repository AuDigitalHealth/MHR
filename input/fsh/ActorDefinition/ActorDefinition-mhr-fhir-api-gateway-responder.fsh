Instance: mhr-fhir-gateway-responder
InstanceOf: ActorDefinition
Title: "MHR FHIR API Gateway Responder"
Usage: #definition
Description: """
The external-facing FHIR API gateway through which client systems access My Health Record content.
"""
* status = #draft
* type = #system
* name = "MHR_FHIR_API_Gateway"
* capabilities = "http://digitalhealth.gov.au/fhir/mhr/CapabilityStatement/mhr-fhir-gateway-responder-cs"
* documentation = """
The API gateway exposes the MHR FHIR API to client systems. Initial interactions include discovery, retrieval, upload of documents and supported first-class resources, and logical removal of selected content through the supported custom operation pattern. It applies the API's validation and authorisation requirements and coordinates processing with internal services; those internal services are outside the scope of this actor.
"""



// * name = "MHR_FHIR_API_Gateway"