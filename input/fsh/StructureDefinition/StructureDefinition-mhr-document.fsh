// Profile: MhrDocument
// Parent: ShipDocumentBundle
// Id: mhr-document
// Title: "MHR Document"
// Description: "The MHR Document profile constrains the [SHIP Document Bundle](http://digitalhealth.gov.au/fhir/crss/StructureDefinition/ship-document-bundle) profile to meet the requirements of the My Health Record (MHR) system."

// * . ^short = "A document submitted or retrieved from MHR system"

// * type from $mhr-record-type-1 (required)

// * entry ^slicing.discriminator.type = #profile
// * entry ^slicing.discriminator.path = "item.resolve()"
// * entry ^slicing.rules = #open
// * entry ^slicing.description = "Slices for the structures of content allowed"
// * entry ^slicing.ordered = false

// TODO - figure out how to change the following List-based slicing to use Bundle structure instead

// * entry contains 
//     fhirDocument 0..1 MS and
//     documentReference 0..1 MS and
//     binaryDocument 0..1 MS

// * entry[fhirDocument].item only Reference(MhrFhirDocument)
// * entry[documentReference].item only Reference(MhrDocumentReference)
// * entry[binaryDocument].item only Reference(MhrBinaryDocument)