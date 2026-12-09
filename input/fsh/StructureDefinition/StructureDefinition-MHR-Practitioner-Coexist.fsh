Profile: MHR_Practitioner_Coexist
Parent: $AUCorePractitioner
Id: mhr-practitioner-coexist
Title: "MHR Practitioner Coexist"
Description: "The Practitioner profile defines the structure and constraints for practitioners in the My Health Record (MHR) system specifically to support MHR indexing and retrieval mechanisms necessary for the coexistence of CDA and FHIR format artefacts."
* ^purpose = "The purpose of this profile is to represent practitioners in the MHR system to support MHR indexing and retrieval mechanisms necessary for the coexistence of CDA and FHIR format artefacts."
* ^status = #draft
* ^experimental = false

* identifier 1.. MS
* identifier ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* identifier ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* identifier ^extension[$obligation][+].extension[code].valueCode = #SHALL:handle
* identifier ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* identifier[hpii] 1..1
* identifier[hpii] MS
* identifier[hpii] ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* identifier[hpii] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* identifier[hpii] ^extension[$obligation][+].extension[code].valueCode = #SHALL:handle
* identifier[hpii] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* name 1..1 MS
* name ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* name ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* name ^extension[$obligation][+].extension[code].valueCode = #SHALL:handle
* name ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* name.family MS
* name.family ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* name.family ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* name.family ^extension[$obligation][+].extension[code].valueCode = #SHALL:handle
* name.family ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* name.given 1.. MS
* name.given ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* name.given ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* name.given ^extension[$obligation][+].extension[code].valueCode = #SHALL:handle
* name.given ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* name.prefix 0..1 MS
* name.prefix ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* name.prefix ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* name.prefix ^extension[$obligation][+].extension[code].valueCode = #SHALL:handle
* name.prefix ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder
