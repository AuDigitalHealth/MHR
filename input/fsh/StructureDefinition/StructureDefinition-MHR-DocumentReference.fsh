// MHR DocumentReference Profile
// Derived from AU Core DocumentReference, acts as the discovery "registry" entry
// for document-style content exchanged with the MHR FHIR API Gateway. AU Core
// DocumentReference already requires support for identifier, status, type,
// category, subject, date, author, content, and context; this profile adds the
// MHR-specific obligations for those elements.
//
// Submission responsibility: the uploading client (requester) SHALL submit this
// resource itself, together with the MHR Document Bundle it indexes, in the same
// upload transaction (see mofFhirGateway_upload_document.md) - the gateway does
// not derive it from the Composition. This follows the IHE Mobile access to
// Health Documents (MHD) "Provide Document Bundle" [ITI-65] pattern, where the
// Document Source submits DocumentReference metadata alongside the document
// content, rather than the IHE MHD "Generate Metadata Option" [ITI-106] pattern
// (considered and not adopted here), where the recipient derives the metadata
// from the document. Client submission was chosen because it is consistent with
// this IG's existing pattern of client-supplied business identifiers for
// first-class resources, and because registry-only metadata (e.g. confidentiality
// or security labelling, practice setting, format code) is not always derivable
// from the Composition alone.
//
// A related design question is intentionally left open and is not addressed by
// this profile:
//  - Supersede/versioning: whether a new document revision is linked to the one
//    it replaces via DocumentReference.relatesTo (replaces), via the Information
//    Instance/Set Identifier lineage already used for first-class resources, or
//    both. No relatesTo constraints are included until this is decided.
//
// Logical removal visibility: the $remove-document operation (see
// OperationDefinition-remove-document.fsh) is expected to make its effect visible
// on this resource, anticipated via a "document-business-state" extension
// referenced in CodeSystem-DocumentReference-RemovalReason.fsh. That extension
// does not yet exist locally or in the au.gov.digitalhealth.fhir.cc dependency
// this IG consumes, and extensions for this IG are expected to be defined in that
// external package rather than here, so it is not declared on this profile until
// it has been published there.

Profile: MHR_DocumentReference
Parent: http://hl7.org.au/fhir/core/StructureDefinition/au-core-documentreference
Id: mhr-documentreference
Title: "MHR DocumentReference"
Description: "This profile defines the MHR DocumentReference structure used as the discovery registry entry for document-style content and is derived from AU Core DocumentReference. It is submitted by the uploading client alongside the [MHR Document Bundle](StructureDefinition-mhr-documentbundle.html) it indexes, and is used to discover and locate that document."

* ^purpose = "The purpose of this profile is to allow document-style clinical content held by the My Health Record FHIR API Gateway to be discovered and located consistently, independently of retrieving the full document Bundle. This profile constrains AU Core DocumentReference so that document-style clinical content held by the My Health Record FHIR API Gateway can be discovered and located consistently, independently of retrieving the full document Bundle."
* ^status = #draft
* ^experimental = true

* . ^extension[$obligation][0].extension[code].valueCode = #SHALL:persist
* . ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* identifier ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate
* identifier ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester
* identifier ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* identifier ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* status ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate
* status ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester
* status ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* status ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* docStatus ^short = "Composition.status of the referenced document"
* docStatus ^definition = "Mirrors the status of the Composition that heads the referenced document Bundle, for example to flag a document as entered-in-error without removing it from the registry. Full lifecycle handling (including how this interacts with logical removal) is to be confirmed."
* docStatus ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* docStatus ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester
* docStatus ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* docStatus ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* type ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate
* type ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester
* type ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* type ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* category ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* category ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester
* category ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* category ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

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

* content ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate
* content ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester
* content ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* content ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* content.attachment ^short = "Location from which the indexed MHR Document Bundle can be retrieved"
* content.attachment.url ^short = "Retrieval URL for the MHR Document Bundle"
* content.attachment.url ^definition = "Resolves to the [MHR Document Bundle](StructureDefinition-mhr-documentbundle.html) indexed by this DocumentReference, for example `[base]/Bundle/{id}`."

* context ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* context ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester
* context ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* context ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder
