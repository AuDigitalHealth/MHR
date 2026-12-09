All notable changes to this Implementation Guide are documented on this page.

Interested in contributing to this IG? See the [Contributing guide](contributing.html) for how to raise issues and propose changes.

### Release 26.0.0 Snapshot 1

- Publication date: 2026-12-10 (git tag `v26.0.0-snapshot-1-fix`)
- Publication status: first preview version for public consultation
- Based on FHIR version: 4.0.1

#### Summary of Substantive Changes

- Various documentation updates, improvements and typo fixes
- Align use of IHI and HPI-I values to those approved for test/documentation usage
- Add documentation for `soft-deletion` support, including OperationDefinition, complex extension and supporting terminologies, whilst also clarifying that an actual deletion is not supported
- Updates to CapabilityStatement artefacts to reflect `soft-deletion` support
- Remove root level HL7 scripts, in line with heightened HL7 security requirements
- Add text clarifying intent of the term 'first-class resource'
- Add preliminary documentation for Bundle of type `document` interactions - for upload, discovery and retrieval
- Mandate HPI-I identifier for MedicationDispense performer actor and MedicationRequest requester
- Implement requirements to support MHR indexing and retrieval mechanisms for submitted FHIR resources, via a mandated Encounter reference, as contained, that includes 2 mandatory requirements
- Mandate MedicationDispense.whenHandedOver and constrain to year, month and day precision
- MedicationRequest.authoredOn constrain to year, month and day precision
- Rename various profiles to include the `_Coexist` suffix, to emphasise support for inter-format coexistence
- Add Practitioner profile with coexistence support for inter-format compatibility
- Add PractitionerRole profile with coexistence support for inter-format compatibility
- Refactor Healthcare Facility Type CodeSystem and ValueSet to reuse published NCTS ANZSIC codes where available
- Refactor Practice Setting Code CodeSystem and ValueSet to reuse published NCTS ANZSIC codes where available (and rename from Clinical Specialty Code)
- Fix typo in release date
- Move resource-specific search parameter documentation for `authoredon` and `whenhandedover` to their respective discovery pages instead of retrieval pages
- Update IG dependencies for AU Core and AU Base (and comment out unused dependencies for now)

### Release 26.0.0-alpha.4

- Publication date: 2026-11-23 (git tag `v26.0.0-alpha.4`)
- Publication status: internal version for vendor partners
- Based on FHIR version: 4.0.1

#### Summary of Substantive Changes

- Added `authoredon` resource-specific search parameter (validation regex, max-two-occurrence rule, range and single-bound examples) to the `MedicationRequest` retrieval page, and the equivalent `whenhandedover` parameter to the `MedicationDispense` retrieval page
- Added `Bundle.link` (`relation: self`) documentation and examples to both resources' retrieval response examples, with a common explanation added to the parent first-class retrieval page
- Linked the parent first-class retrieval page to the new resource-specific search parameter sections for both resources
- Updated the CapabilityStatement artefacts (`mhr-api-gateway`, `mhr-client`) to document the `authoredon`/`whenhandedover` validation rule (date format, permitted prefixes, max occurrences)
- Clarified across discovery pages that only `gt`, `lt`, `ge`, `le` prefixes are permitted for `authoredon`/`whenhandedover`
- Refactored Identifier profiles to be renamed 'Information Set Identifier' and 'Information Instance Identifier' and updated all relevant documentation and examples accordingly; removed constraints on Identifier.type pending community consultations
- Added repository documentation for external facing readers in GitHub, such as README, code of conduct and contributing files
- Added contribution guidelines linked from this page
- Improved home page content and structure for better clarity and navigation
- Capitalised menu pages
- Refactored actor definitions and capability statements in line with 'requester' and 'responder' terminology
- Initial content added for conformance
- Various other documentation updates and improvements

### Release 26.0.0-alpha.3

- Publication date: 2026-11-06 (git tag `v26.0.0-alpha.3`)
- Publication status: internal version for vendor partners
- Based on FHIR version: 4.0.1

#### Summary of Substantive Changes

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

- Publication date: 2026-10-23 (git tag `v26.0.0-alpha.2`)
- Publication status: internal version for vendor partners
- Based on FHIR version: 4.0.1

#### Summary of Substantive Changes

- Added preliminary content for the MHR FHIR API Gateway interfaces, focussing on patterns for first-class resource [upload](mofFhirGateway_upload_firstclass.html) and [retrieval](mofFhirGateway_retrieval_firstclass.html).
- Extended this to include initial support for `MedicationRequest` [upload](mofFhirGateway_upload_medicationrequest.html) and [retrieval](mofFhirGateway_retrieval_firstclass_medicationrequest.html)
- Added preliminary Common MedicationRequest profile to support the `MedicationRequest` [upload](mofFhirGateway_upload_medicationrequest.html) flow.
- Added preliminary [ActorDefinitions](actors.html) and [CapabilityStatements](capability-statements.html) for the MHR FHIR Client and MHR FHIR API Gateway.
- Added success/failure OperationOutcome examples.

### Release 26.0.0-alpha.1

- Publication date: 2026-10-06 (git tag `v26.0.0-alpha.1`)
- Publication status: internal version for vendor partners
- Based on FHIR version: 4.0.1

#### Summary of Substantive Changes

- Initial build of the Implementation Guide based on FHIR version 4.0.1 with placeholder skeleton content.
