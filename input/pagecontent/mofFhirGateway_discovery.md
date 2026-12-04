{% include status-progress.md status="wip" %}

Discovery allows an authorised client to find what content exists for a patient before retrieving a specific artefact.

In this guide, "document-style content" refers to clinical content submitted and retrieved as a document Bundle, whereas "first-class resources" refers to individual clinical resources (for example MedicationRequest or MedicationDispense) submitted and retrieved directly, without being wrapped in a Bundle. A Document Bundle is itself a first-class FHIR resource; the two terms are used here only to distinguish these two upload and retrieval patterns, not to imply that document Bundles are a lesser resource type.

### Discovery patterns

1. Get list of clinical documents for a patient - refer to [MHR FHIR API Gateway - Get document list](mofFhirGateway_discovery_document.html)

2. Get list of first-class resources for a patient - refer to [MHR FHIR API Gateway - Get first-class resources list](mofFhirGateway_discovery_firstclass.html)
