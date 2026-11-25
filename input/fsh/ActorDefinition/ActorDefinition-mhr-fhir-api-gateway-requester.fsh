Instance: mhr-fhir-gateway-requester
InstanceOf: ActorDefinition
Title: "MHR FHIR API Gateway Requester"
Usage: #definition
Description: """
An external client system that submits requests to the MHR FHIR API Gateway.
"""
* status = #draft
* type = #system
* name = "MHR_FHIR_API_Gateway_Requester"
* capabilities = "http://digitalhealth.gov.au/fhir/mhr/CapabilityStatement/mhr-fhir-gateway-requester-cs"
* documentation = """
The client initiates authorised FHIR requests to the MHR FHIR API Gateway. Initial interactions include discovering available clinical content, retrieving documents or supported first-class resources, submitting documents or supported first-class resources, and initiating logical removal through the supported custom operation pattern.
"""
