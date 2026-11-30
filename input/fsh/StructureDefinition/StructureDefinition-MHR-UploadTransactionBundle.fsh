

Profile: MHR_UploadTransactionBundle
Parent: Bundle
Id: mhr-uploadtransactionbundle
Title: "MHR Upload Transaction Bundle"
Description: "This profile constrains the HL7 International FHIR Bundle resource to represent an upload transaction bundle containing a clinical document and DocumentReference."

* ^purpose = "This profile constrains the HL7 International FHIR Bundle resource so that document-style clinical content can be exchanged with the My Health Record FHIR API Gateway as a single, self-contained, immutable artefact."
* ^status = #draft
* ^experimental = false

// Bundle must be a transaction
* type = #transaction (exactly)

* entry ^slicing.discriminator[0].type = #profile
* entry ^slicing.discriminator[0].path = "resource"
* entry ^slicing.discriminator[1].type = #type
* entry ^slicing.discriminator[1].path = "resource"
* entry ^slicing.rules = #open
* entry ^short = "Transaction entries"
* entry ^definition = "Entries in this transaction Bundle. Must include a DocumentReference and a Bundle of type document"
* entry contains
    patient 1..1 MS and
    documentReference 1..1 MS and
    clinicalDocument 1..1 MS

* entry[clinicalDocument].resource only MHR_DocumentBundle
* entry[clinicalDocument].resource ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate
* entry[clinicalDocument].resource ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester
* entry[clinicalDocument].resource ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* entry[clinicalDocument].resource ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* entry[documentReference].resource only MHR_DocumentReference
* entry[documentReference].resource ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate
* entry[documentReference].resource ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester
* entry[documentReference].resource ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* entry[documentReference].resource ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder
