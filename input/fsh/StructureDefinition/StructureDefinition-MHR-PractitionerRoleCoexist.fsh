Profile: MHR_PractitionerRole_Coexist
Parent: $AUCorePractitionerRole
Id: mhr-practitionerrole-coexist
Title: "MHR PractitionerRole Coexist"
Description: "The PractitionerRole profile defines the structure and constraints for practitioner roles in the My Health Record (MHR) system specifically to support MHR indexing and retrieval mechanisms necessary for the coexistence of CDA and FHIR format artefacts."
* ^purpose = "The purpose of this profile is to represent practitioners in the MHR system to support MHR indexing and retrieval mechanisms necessary for the coexistence of CDA and FHIR format artefacts."
* ^status = #draft
* ^experimental = false

* practitioner only Reference(MHR_Practitioner_Coexist)
* code 1..1
* specialty 1..1
