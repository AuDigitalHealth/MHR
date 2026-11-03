All notable changes to this Implementation Guide are documented on this page.

### Release 26.0.0-alpha.3

- Publication date: 2024-11-06 (git tag `v26.0.0-alpha.3`)
- Publication status: internal version for vendor partners
- Based on FHIR version: 4.0.1

#### Summary of substantive changes

- renamed *Common MedicationRequest* profile to *MHR MedicationRequest* profile
- improved documentation for consistency and clarity across the Implementation Guide
- add preliminary actor obligations on the MHR Medication and MHR MedicationRequest profiles
- updated CapabilityStatement artefacts to align to project OpenAPI documentation

### Release 26.0.0-alpha.2

- Publication date: 2024-10-23 (git tag `v26.0.0-alpha.2`)
- Publication status: internal version for vendor partners
- Based on FHIR version: 4.0.1

#### Summary of substantive changes

- Added preliminary content for the MHR FHIR API Gateway interfaces, focussing on patterns for first-class resource [upload](mofFhirGateway_upload_firstclass.html) and [retrieval](mofFhirGateway_retrieval_firstclass.html).
- Extended this to include initial support for `MedicationRequest` [upload](mofFhirGateway_upload_medicationrequest.html) and [retrieval](mofFhirGateway_retrieval_firstclass_medicationrequest.html)
- Added preliminary [Common MedicationRequest profile](StructureDefinition-mhr-medicationrequest.html) to support the `MedicationRequest` [upload](mofFhirGateway_upload_medicationrequest.html) flow.
- Added preliminary [ActorDefinitions](actors.html) and [CapabilityStatements](capability-statements.html) for the MHR FHIR Client and MHR FHIR API Gateway.
- Added success/failure OperationOutcome examples.

### Release 26.0.0-alpha.1

- Publication date: 2024-10-06 (git tag `v26.0.0-alpha.1`)
- Publication status: internal version for vendor partners
- Based on FHIR version: 4.0.1

#### Summary of substantive changes

- Initial build of the Implementation Guide based on FHIR version 4.0.1 with placeholder skeleton content.
