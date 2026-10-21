This page defines the system actors involved in the initial MHR FHIR Façade API interactions.

### MHR FHIR Client

An external client system that initiates authorised requests to discover, retrieve, or submit clinical content through the MHR FHIR API Gateway.

See the [MHR FHIR Client ActorDefinition](ActorDefinition-mhr-fhir-client.html).

### MHR FHIR API Gateway

The external-facing API that accepts client requests, applies the API's validation and authorisation requirements, and coordinates processing with internal services.

See the [MHR FHIR API Gateway ActorDefinition](ActorDefinition-mhr-fhir-apigateway.html).

The initial interactions are described in the [MHR FHIR API Gateway Interfaces](mhr-interfaces.html) documentation. Actor definitions describe the roles; detailed interaction requirements are specified on the relevant interface pages.
