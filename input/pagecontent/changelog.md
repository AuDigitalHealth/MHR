All notable changes to this Implementation Guide are documented on this page.

### Release 26.0.0-alpha.4

- Publication date: 2024-11-23 (git tag `v26.0.0-alpha.4`)
- Publication status: internal version for vendor partners
- Based on FHIR version: 4.0.1

#### Summary of substantive changes

- TBD

### Release 26.0.0-alpha.3

- Publication date: 2024-11-06 (git tag `v26.0.0-alpha.3`)
- Publication status: internal version for vendor partners
- Based on FHIR version: 4.0.1

#### Summary of substantive changes

- Updated the IG home page to reflect the latest structure and content for the MHR FHIR API Gateway interfaces
- Added documentation for discovery mechanisms in the MHR FHIR API Gateway, including examples for `MedicationRequest` and `MedicationDispense` retrieval
- Added documentation for upload of first-class `MedicationDispense` resources, including `OperationOutcome` examples
- Added the MHR `MedicationDispense` profile and supporting example
- Renamed the *Common MedicationRequest* profile to the *MHR MedicationRequest* profile, and the *Common Medication* profile to the *MHR Medication* profile
- Added two new profiles: MHR Set Identifier and MHR Business Document Identifier, with supporting examples and updated documentation
- Mandated contained `Medication` instances within the MHR `MedicationRequest` profile
- Improved documentation consistency and clarity across the Implementation Guide
- Added a preliminary OAuth developer guide page, with links from the relevant header sections
- Added a markdown page for request and response header requirements and incorporated them into documentation
- Added preliminary actor obligations for the MHR Medication and MHR MedicationRequest profiles
- Added optional pagination search parameters for first-class resource retrieval: `_count` and `_offset` for `MedicationRequest`, `_count` and `_page_token` for `MedicationDispense`
- Updated the CapabilityStatement artefacts to align with the project OpenAPI documentation for `MedicationRequest` and `MedicationDispense`
- Updated the LOINC copyright statement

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
