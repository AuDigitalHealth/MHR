// MHR Medication Profile
// Derived from AU Core Medication, provides common constraints intended
// for broader reuse across ADHA medication mappings.

Profile: MHR_Medication
Parent: http://hl7.org.au/fhir/core/StructureDefinition/au-core-medication
Id: mhr-medication
Title: "MHR Medication"
Description: "This profile defines a preliminary MHR Medication structure and is derived from AU Core Medication. It supports native FHIR vendor systems as well as medication data originating from CDA documents."
* ^purpose = "The purpose of this profile is to allow exchange of medication content as a first-class resource with the My Health Record FHIR API Gateway."
* ^status = #draft
* ^experimental = true

* extension contains
    Medication_Formula_String named formula 0..1 and
    Medication_Additional_Therapeutic_Good_Detail_String named additionalTherapeuticGoodDetail 0..1 and
    http://hl7.org.au/fhir/StructureDefinition/medication-generic-name named genericName 0..1 and
    http://hl7.org.au/fhir/StructureDefinition/medication-strength named strength 0..1

// NOTE: Medication.code already inherits a SHALL:populate-if-known/SHALL:no-error
// obligation pair from AU Core. SUSHI (v3.21.1) cannot cleanly add a second,
// MHR-specific obligation pair alongside an inherited one on this element --
// every indexing strategy tried ([0]/[+], [+]/[+], explicit numeric indices,
// full restatement) produces malformed duplicate code/actor sub-extensions
// that crash the IG Publisher. Relying on the inherited AU Core obligation only.
* code MS

* extension[formula] MS
* extension[formula] ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* extension[formula] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* extension[formula] ^extension[$obligation][+].extension[code].valueCode = #SHALL:handle
* extension[formula] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* extension[additionalTherapeuticGoodDetail] MS
* extension[additionalTherapeuticGoodDetail] ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* extension[additionalTherapeuticGoodDetail] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* extension[additionalTherapeuticGoodDetail] ^extension[$obligation][+].extension[code].valueCode = #SHALL:handle
* extension[additionalTherapeuticGoodDetail] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* extension[genericName] MS
* extension[genericName] ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* extension[genericName] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* extension[genericName] ^extension[$obligation][+].extension[code].valueCode = #SHALL:handle
* extension[genericName] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* extension[strength] MS
* extension[strength] ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* extension[strength] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* extension[strength] ^extension[$obligation][+].extension[code].valueCode = #SHALL:handle
* extension[strength] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* manufacturer MS
* manufacturer ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* manufacturer ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* manufacturer ^extension[$obligation][+].extension[code].valueCode = #SHALL:handle
* manufacturer ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* form MS
* form ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate
* form ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* form ^extension[$obligation][+].extension[code].valueCode = #SHALL:handle
* form ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder
