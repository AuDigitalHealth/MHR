// MHR Composition Profile
// Derived from the HL7 International FHIR Clinical Documents IG's Clinical
// Document Composition profile (http://hl7.org/fhir/uv/fhir-clinical-document),
// which already requires support for status, type, subject, date, author, title,
// custodian, and section (with section.title/code/text), and already provides
// optional Composition.relatesTo slices for "replaces" and "appends". This
// profile adds the MHR-specific obligations and narrows the subject to an AU
// Core Patient.
//
// This profile is deliberately generic. As with the first-class resource pattern
// (where MedicationRequest/MedicationDispense each received a dedicated child
// profile), document-type-specific constraints (e.g. required sections for a
// particular clinical document type) are expected to be added as dedicated child
// profiles once specific document types are confirmed.
//
// Note: Composition.relatesTo is inherited as optional from the parent profile
// and is not further constrained here, as the mechanism for superseding an
// existing document (relatesTo vs. the Information Instance/Set Identifier
// lineage used for first-class resources) has not yet been decided.

Profile: MHR_Composition
Parent: $ClinicalDocumentComposition
Id: mhr-composition
Title: "MHR Composition"
Description: "This profile constrains the HL7 International FHIR Clinical Document Composition profile to provide the header metadata and section index for a document Bundle submitted to, discovered from, or retrieved from the My Health Record FHIR API Gateway. It is always used as the first entry of a [MHR Document Bundle](StructureDefinition-mhr-documentbundle.html)."

* ^purpose = "This profile constrains the HL7 International FHIR Clinical Document Composition profile so that the header metadata and section structure of a clinical document can be represented consistently within an MHR Document Bundle."
* ^status = #draft
* ^experimental = false

* . ^extension[$obligation][0].extension[code].valueCode = #SHALL:persist
* . ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* status ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate
* status ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester
* status ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* status ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* type ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate
* type ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester
* type ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* type ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* subject only Reference(http://hl7.org.au/fhir/core/StructureDefinition/au-core-patient)
* subject ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate
* subject ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester
* subject ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* subject ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* date ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate
* date ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester
* date ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* date ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* author ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate
* author ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester
* author ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* author ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* title ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate
* title ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester
* title ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* title ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* section ^short = "Document sections indexing the Bundle's clinical content"
* section ^definition = "Each section SHALL reference, via section.entry, one or more resources that are also present as entries in the enclosing MHR Document Bundle."
* section.entry ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* section.entry ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester
* section.entry ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* section.entry ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder
