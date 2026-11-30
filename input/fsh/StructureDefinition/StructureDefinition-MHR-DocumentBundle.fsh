// MHR Document Bundle Profile
// Derived from the HL7 International FHIR Clinical Documents IG's Clinical
// Document Bundle profile (http://hl7.org/fhir/uv/fhir-clinical-document), which
// already constrains Bundle.type=document, requires a business identifier and
// timestamp, and requires the first entry to be a Composition. This profile adds
// only the MHR-specific obligations and narrows the Composition entry to the
// MHR Composition profile.
//
// This resource is submitted by the uploading client together with an
// [MHR DocumentReference](StructureDefinition-mhr-documentreference.html)
// registry entry, in the same upload transaction - see
// mofFhirGateway_upload_document.md and the submission-responsibility note on
// MHR_DocumentReference for the rationale.
//
// Note: the mechanism for superseding an existing document Bundle (e.g. via
// Composition.relatesTo, already available but optional on the parent profile,
// or via the Information Instance/Set Identifier lineage already used for
// first-class resources) has not yet been decided and is intentionally out of
// scope of this profile.

Profile: MHR_DocumentBundle
Parent: $ClinicalDocumentBundle
Id: mhr-documentbundle
Title: "MHR Document Bundle"
Description: "This profile constrains the HL7 International FHIR Clinical Document Bundle profile to represent a complete, immutable clinical document submitted to, discovered from, or retrieved from the My Health Record FHIR API Gateway. Its first entry is a Composition conforming to the [MHR Composition](StructureDefinition-mhr-composition.html) profile that indexes the clinical content carried by the remaining entries."

* ^purpose = "This profile constrains the HL7 International FHIR Clinical Document Bundle profile so that document-style clinical content can be exchanged with the My Health Record FHIR API Gateway as a single, self-contained, immutable artefact."
* ^status = #draft
* ^experimental = false

* . ^extension[$obligation][0].extension[code].valueCode = #SHALL:persist
* . ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* identifier ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate
* identifier ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester
* identifier ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* identifier ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* timestamp ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate
* timestamp ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester
* timestamp ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* timestamp ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* entry[clinical-document-composition].resource only MHR_Composition

* entry[clinical-document-composition].resource ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate
* entry[clinical-document-composition].resource ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester
* entry[clinical-document-composition].resource ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* entry[clinical-document-composition].resource ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder
