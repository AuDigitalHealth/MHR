Profile: MHR_Organization_Coexist
Parent: $AUCoreOrganization
Id: mhr-organization-coexist
Title: "MHR Organization Coexist"
Description: "The Organization profile defines the structure and constraints for organisations in the My Health Record (MHR) system specifically to support MHR indexing and retrieval mechanisms necessary for the coexistence of CDA and FHIR format artefacts."
* ^purpose = "The purpose of this profile is to represent organisations in the MHR system to support MHR indexing and retrieval mechanisms necessary for the coexistence of CDA and FHIR format artefacts."
* ^status = #draft
* ^experimental = false

* type 1..1 MS
* type from MHR_Healthcare_Facility_TypeCode_VS (required)
* type ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* type ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* type ^extension[$obligation][+].extension[code].valueCode = #SHALL:handle
* type ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder
