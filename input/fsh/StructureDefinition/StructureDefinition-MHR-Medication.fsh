// MHR Medication Profile
// Derived from AU Core Medication, provides common constraints intended
// for broader reuse across ADHA medication mappings.

Profile: MHR_Medication
Parent: http://hl7.org.au/fhir/core/StructureDefinition/au-core-medication
Id: mhr-medication
Title: "MHR Medication"
Description: "This profile defines the MHR Medication structure for ADHA mapping use cases. Derived from AU Core Medication with shared extensions to capture formula, strength, quantity description, and supplementary therapeutic good details from source CDA documents."
* ^purpose = "The purpose of this profile is to provide a reusable Medication profile layer for ADHA mappings, isolating common structural constraints from use-case-specific obligations and mandatory rules."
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
