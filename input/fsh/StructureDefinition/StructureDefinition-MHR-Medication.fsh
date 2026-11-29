// MHR Medication Profile
// Derived from AU Core Medication, provides common constraints intended
// for broader reuse across ADHA medication mappings.

Profile: MHR_Medication
Parent: http://hl7.org.au/fhir/core/StructureDefinition/au-core-medication
Id: mhr-medication
Title: "MHR Medication"
Description: "This profile defines a preliminary MHR Medication structure and is derived from AU Core Medication. It supports native FHIR vendor systems as well as medication data originating from CDA documents."
* ^purpose = "This profile constrains AU Core Medication for exchange of medication content as a first-class resource with the My Health Record FHIR API Gateway, so that medication data from native FHIR systems and from CDA-sourced prescriptions can be represented consistently."
* ^status = #draft
* ^experimental = false

* . ^extension[$obligation][0].extension[code].valueCode = #SHALL:persist
* . ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* extension contains
    Medication_Formula_String named formula 0..1 and
    Medication_Additional_Therapeutic_Good_Detail_String named additionalTherapeuticGoodDetail 0..1 and
    http://hl7.org.au/fhir/StructureDefinition/medication-generic-name named genericName 0..1 and
    http://hl7.org.au/fhir/StructureDefinition/medication-strength named strength 0..1

* code ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* code ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* code ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* code ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* extension[formula] ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* extension[formula] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* extension[formula] ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* extension[formula] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* extension[additionalTherapeuticGoodDetail] ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* extension[additionalTherapeuticGoodDetail] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* extension[additionalTherapeuticGoodDetail] ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* extension[additionalTherapeuticGoodDetail] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* extension[genericName] ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* extension[genericName] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* extension[genericName] ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* extension[genericName] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* extension[strength] ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* extension[strength] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* extension[strength] ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* extension[strength] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* manufacturer ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* manufacturer ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* manufacturer ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* manufacturer ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* form ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate
* form ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* form ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* form ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder
