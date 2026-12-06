Profile: MHR_EncounterXDSb
Parent: $AUCoreEncounter
Id: mhr-encounter-xdsb
Title: "MHR Encounter XDSb"
Description: "The Encounter profile defines the structure and constraints for encounters in the My Health Record (MHR) system specifically to support MHR indexing and retrieval mechanisms."
* ^purpose = "To represent encounters in the MHR system to support MHR indexing and retrieval mechanisms."
* ^status = #draft
* ^experimental = true

* serviceType 1..1
* serviceType from MHR_Clinical_Specialty_Code_VS (required)

* serviceProvider 1..1
* serviceProvider only Reference(MHR_OrganizationXDSb)
* serviceProvider ^type[0].aggregation[+] = #contained
