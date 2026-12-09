Profile: MHR_Encounter_Coexist
Parent: $AUCoreEncounter
Id: mhr-encounter-coexist
Title: "MHR Encounter Coexist"
Description: "The Encounter profile defines the structure and constraints for encounters in the My Health Record (MHR) system specifically to support MHR indexing and retrieval mechanisms necessary for the coexistence of CDA and FHIR format artefacts."
* ^purpose = "The purpose of this profile is to represent encounters in the MHR system to support indexing and retrieval mechanisms necessary for the coexistence of CDA and FHIR format artefacts."
* ^status = #draft
* ^experimental = false

* serviceType 1..1 MS
* serviceType from MHR_Practice_Setting_Code_VS (required)
* serviceType MS
* serviceType ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* serviceType ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* serviceType ^extension[$obligation][+].extension[code].valueCode = #SHALL:handle
* serviceType ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* serviceProvider 1..1 MS
* serviceProvider only Reference(MHR_Organization_Coexist)
* serviceProvider ^type[0].aggregation[+] = #contained
* serviceProvider ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* serviceProvider ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* serviceProvider ^extension[$obligation][+].extension[code].valueCode = #SHALL:handle
* serviceProvider ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder
