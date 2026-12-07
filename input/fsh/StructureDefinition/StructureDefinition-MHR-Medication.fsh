Profile: MHR_Medication_Coexist
Parent: http://hl7.org.au/fhir/core/StructureDefinition/au-core-medication
Id: mhr-medication-coexist
Title: "MHR Medication Coexist"
Description: "This profile defines a preliminary MHR Medication structure and is derived from AU Core Medication. It supports coexistence of medication data in both CDA and FHIR formats."
* ^purpose = "The purpose of this profile is to represent medication events in the MHR system to support indexing and retrieval mechanisms necessary for the coexistence of CDA and FHIR format artefacts."
* ^status = #draft
* ^experimental = false

* extension contains
    Medication_Formula_String named formula 0..1 and
    Medication_Additional_Therapeutic_Good_Detail_String named additionalTherapeuticGoodDetail 0..1 and
    http://hl7.org.au/fhir/StructureDefinition/medication-generic-name named genericName 0..1 and
    http://hl7.org.au/fhir/StructureDefinition/medication-strength named strength 0..1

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
