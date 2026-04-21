Profile: MhrXDSbDocumentReference
Parent: MinimalDocumentReference
Id: mhr-xdsb-documentreference
Title: "MHR XDS.b Document Reference"
Description: "The MHR XDS.b Document Reference profile provides a reference to a document within the My Health Record (MHR) system and represents data obtained from the XDS.b data source."
* . ^short = "A reference to a document in the MHR system"

* masterIdentifier ^short = "The unique identifier for the document in the MHR system"
* masterIdentifier MS

* status ^short = "The status of the document reference"
* status MS

// * docStatus ^short = "The document status of the document reference"
// * docStatus MS 
// * docStatus 1..


* type ^short = "The type of the document reference (typeCode)"
* type 1..
* type MS

* category ^short = "The category of the document reference (classCode)"
* category 1..
* category MS

* subject ^short = "The subject of the document reference"
* subject 1..
* subject MS

* date ^short = "The date of the document reference"
* date 1..
* date MS

* author ^short =  "The author of the document reference"
* author 1..*
* author MS

* description ^short = "A human-readable description of the document reference"
* description MS
* description 1..

* content.attachment.contentType ^short = "The MIME type of the content"
* content.attachment.contentType MS

* content.attachment.language ^short = "The human language of the content (BCP-47)"
* content.attachment.language 1..
* content.attachment.language MS

* content.attachment.url ^short = "URL or identifier of repository where document is stored"
* content.attachment.url MS

* content.attachment.size ^short = "The size of the content in bytes"
* content.attachment.size 1..
* content.attachment.size MS

* content.attachment.hash ^short = "The hash of the content (SHA-1 or SHA-256)"
* content.attachment.hash 1..
* content.attachment.hash MS

* content.attachment.creation ^short = "The date and time when the original content was created"
* content.attachment.creation 1..
* content.attachment.creation MS

* content.format ^short = "A set of rules under which this content was created"
* content.format MS
* content.format 1..


