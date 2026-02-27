Profile: MhrFhirDocument
Parent: ClinicalDocumentBundle
Id: mhr-fhir-document
Title: "MHR FHIR Document"
Description: "This profile constrains the Clinical Document Bundle for use in the My Health Record system. It ensures the bundle composition uses the MHR Clinical Document Composition profile."

* . ^short = "MHR FHIR Document"

* entry ^slicing.discriminator.type = #type
* entry ^slicing.discriminator.path = "$this.resource"
* entry ^slicing.rules = #open
* entry contains composition 1..1
* entry[composition].resource only MhrClinicalDocumentComposition
* entry[composition].resource ^definition = "The composition resource in this bundle must conform to the MHR Clinical Document Composition profile."