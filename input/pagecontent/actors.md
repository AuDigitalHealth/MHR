This page defines the system actors involved in the initial MHR FHIR API Gateway interactions.

### MHR FHIR API Gateway Requester

An external client system that initiates authorised requests to discover, retrieve, or submit clinical content through the MHR FHIR API Gateway.

See the [MHR FHIR API Gateway Requester ActorDefinition](ActorDefinition-mhr-fhir-gateway-requester.html).

### MHR FHIR API Gateway Responder

The MHR FHIR API Gateway Responder is the external-facing API system that accepts client requests, applies the API's validation and authorisation requirements, and coordinates processing with internal services.

See the [MHR FHIR API Gateway Responder ActorDefinition](ActorDefinition-mhr-fhir-gateway-responder.html).

The initial interactions are described in the [MHR FHIR API Gateway Interfaces](mhr-interfaces.html) documentation. Actor definitions describe the roles; detailed interaction requirements are specified on the relevant interface pages.
