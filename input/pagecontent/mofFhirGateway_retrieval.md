{% include status-progress.md status="wip" %}

After an artefact has been discovered (for example via DocumentReference search or resource list queries), the client can retrieve that specific artefact using the identifier returned by discovery.

### Retrieval patterns for specific artefacts

1. Retrieve specific clinical document (FHIR Document Bundle) - refer to [MHR FHIR API Gateway - Get document](mofFhirGateway_retrieval_document.html)

2. Retrieve specific first-class resource (for example DiagnosticReport or MedicationDispense) - refer to [MHR FHIR API Gateway - Get first-class resource](mofFhirGateway_retrieval_firstclass.html). Retrieval of the following first-class resources are supported:

    * [Retrieve MedicationRequest](mofFhirGateway_retrieval_firstclass_medicationrequest.html)
    * [Retrieve MedicationDispense](mofFhirGateway_retrieval_firstclass_medicationdispense.html)
