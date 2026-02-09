Profile: MhrDocument
Parent: Ship
Id: mhr-document
Title: "MHR Document"
Description: "The MHR Document profile constrains the [SHIP](http://digitalhealth.gov.au/fhir/crss/StructureDefinition/ship) profile to meet the requirements of the My Health Record (MHR) system."

* . ^short = "A document submitted or retrieved from MHR system"

* code from $mhr-record-type-1 (required)

* entry ^slicing.discriminator.type = #profile
* entry ^slicing.discriminator.path = "item.resolve()"
* entry ^slicing.rules = #open
* entry ^slicing.description = "Slices for the structures of content allowed"
* entry ^slicing.ordered = false

* entry contains 
    fhirDocument 0..1 MS and
    documentReference 0..1 MS and
    binaryDocument 0..1 MS

* entry[fhirDocument].item only Reference(MhrFhirDocument)
* entry[documentReference].item only Reference(MhrDocumentReference)
* entry[binaryDocument].item only Reference(MhrBinaryDocument)