{% include status-progress.md status="wip" %}

Upload allows an authorised client to submit new clinical content to MHR, either as document-style content or as individually submitted first-class resources.

In this guide, "document-style content" refers to clinical content submitted and retrieved as a FHIR Document Bundle, whereas "first-class resources" refers to individual clinical resources (for example MedicationRequest or MedicationDispense) submitted and retrieved directly, without being wrapped in a Bundle. A Document Bundle is itself a first-class FHIR resource; the two terms are used here only to distinguish these two upload and retrieval patterns, not to imply that document Bundles are a lesser resource type.

### Upload patterns

1. Upload clinical document as FHIR Document Bundle - refer to [MHR FHIR API Gateway - Upload document](mofFhirGateway_upload_document.html)

2. Upload first-class resource - refer to [MHR FHIR API Gateway - Upload first-class resource](mofFhirGateway_upload_firstclass.html).
