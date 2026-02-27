Profile: MhrClinicalDocumentComposition
Parent: ClinicalDocumentComposition
Id: mhr-clinical-document-composition
Title: "MHR Clinical Document Composition"
Description: "This profile constrains the Clinical Document Composition for use in the My Health Record system. It ensures the composition subject references an MHR Patient and enforces required section elements."

* . ^short = "MHR Clinical Document Composition"

* subject only Reference(MhrPatient)
* subject ^definition = "The patient who is the subject of this clinical document. Must reference an MHR Patient profile."

* author 1..1
* author ^short = "Document author"
* author ^definition = "The author of this clinical document."

* encounter only Reference($au-core-encounter)
* encounter 1..1 MS
* encounter ^short = "Required encounter context"
* encounter ^definition = "The healthcare encounter during which this clinical document was created. Must reference an AU Core Encounter profile."

* section.code 1..1
* section.code ^short = "Required section classification code"
* section.code ^definition = "A code that classifies the section for processing and retrieval. This code is required for all sections."

* section.title 1..1
* section.title ^short = "Required section title"
* section.title ^definition = "A human-readable title for the section. This title is required for all sections to ensure clarity and usability."

