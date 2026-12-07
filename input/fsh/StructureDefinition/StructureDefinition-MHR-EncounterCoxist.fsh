Profile: MHR_Encounter_Coexist
Parent: $AUCoreEncounter
Id: mhr-encounter-coexist
Title: "MHR Encounter Coexist"
Description: "The Encounter profile defines the structure and constraints for encounters in the My Health Record (MHR) system specifically to support MHR indexing and retrieval mechanisms necessary for the coexistence of CDA and FHIR format artefacts."
* ^purpose = "The purpose of this profile is to represent encounters in the MHR system to support indexing and retrieval mechanisms necessary for the coexistence of CDA and FHIR format artefacts."
* ^status = #draft
* ^experimental = false

* serviceType 1..1
* serviceType from MHR_Clinical_Specialty_Code_VS (required)

* serviceProvider 1..1
* serviceProvider only Reference(MHR_Organization_Coexist)
* serviceProvider ^type[0].aggregation[+] = #contained
