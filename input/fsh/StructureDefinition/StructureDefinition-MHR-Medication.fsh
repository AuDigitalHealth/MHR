// Common Medication Profile
// Derived from AU Core Medication, provides common constraints intended
// for broader reuse across ADHA medication mappings.
//
// Note: Medication_Dispense_Unique_Prescription_Number_String is excluded here
// as its context is MedicationDispense only.

Profile: Common_Medication
Parent: http://hl7.org.au/fhir/core/StructureDefinition/au-core-medication
Id: common-medication
Title: "Common Medication"
Description: "Common Medication profile for ADHA mapping use cases. Derived from AU Core Medication with shared extensions to capture formula, strength, quantity description, and supplementary therapeutic good details from source CDA documents."
* ^purpose = "The purpose of this profile is to provide a reusable Medication profile layer for ADHA mappings, isolating common structural constraints from use-case-specific obligations and mandatory rules."
* ^status = #draft
* ^experimental = false

* extension contains
    Medication_Formula_String named formula 0..1 and
    Medication_Additional_Therapeutic_Good_Detail_String named additionalTherapeuticGoodDetail 0..1 and
    http://hl7.org.au/fhir/StructureDefinition/medication-generic-name named genericName 0..1 and
    http://hl7.org.au/fhir/StructureDefinition/medication-strength named strength 0..1
