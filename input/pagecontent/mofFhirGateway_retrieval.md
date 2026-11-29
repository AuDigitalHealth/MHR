{% include status-progress.md status="wip" %}

After an artefact has been discovered (for example via DocumentReference search or resource list queries), the client can retrieve that specific artefact using the identifier returned by discovery.

In this guide, "document-style content" refers to clinical content submitted and retrieved as a FHIR Document Bundle, whereas "first-class resources" refers to individual clinical resources (for example MedicationRequest or MedicationDispense) submitted and retrieved directly, without being wrapped in a Bundle. A Document Bundle is itself a first-class FHIR resource; the two terms are used here only to distinguish these two upload and retrieval patterns, not to imply that document Bundles are a lesser resource type.

### Retrieval patterns for specific artefacts

1. Retrieve specific clinical document (FHIR Document Bundle) - refer to [MHR FHIR API Gateway - Get document](mofFhirGateway_retrieval_document.html)

2. Retrieve specific first-class resource (for example DiagnosticReport or MedicationDispense) - refer to [MHR FHIR API Gateway - Get first-class resource](mofFhirGateway_retrieval_firstclass.html).
