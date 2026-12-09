Profile: MHR_PractitionerRole_Coexist
Parent: $AUCorePractitionerRole
Id: mhr-practitionerrole-coexist
Title: "MHR PractitionerRole Coexist"
Description: "The PractitionerRole profile defines the structure and constraints for practitioner roles in the My Health Record (MHR) system specifically to support MHR indexing and retrieval mechanisms necessary for the coexistence of CDA and FHIR format artefacts."
* ^purpose = "The purpose of this profile is to represent practitioners in the MHR system to support MHR indexing and retrieval mechanisms necessary for the coexistence of CDA and FHIR format artefacts."
* ^status = #draft
* ^experimental = false

* practitioner MS
* practitioner only Reference(MHR_Practitioner_Coexist)
* practitioner ^type[0].aggregation[+] = #contained
* practitioner ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* practitioner ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* practitioner ^extension[$obligation][+].extension[code].valueCode = #SHALL:handle
* practitioner ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* code 1..1 
* code MS
* code ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* code ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* code ^extension[$obligation][+].extension[code].valueCode = #SHALL:handle
* code ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* specialty 1..1
* specialty MS
* specialty ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* specialty ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* specialty ^extension[$obligation][+].extension[code].valueCode = #SHALL:handle
* specialty ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder
