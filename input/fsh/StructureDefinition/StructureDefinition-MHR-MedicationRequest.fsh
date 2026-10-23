// MHR MedicationRequest Profile
// Derived from AU Core MedicationRequest, provides common constraints intended
// for broader reuse across ADHA medication request mappings.

Profile: MHR_MedicationRequest
Parent: http://hl7.org.au/fhir/core/StructureDefinition/au-core-medicationrequest
Id: mhr-medicationrequest
Title: "MHR MedicationRequest"
Description: "This profile defines the MHR MedicationRequest structure for ADHA mapping use cases. Derived from AU Core MedicationRequest with shared structural constraints and extension bindings for CDA-to-FHIR transformations."
* ^purpose = "The purpose of this profile is to provide a reusable MedicationRequest profile layer for ADHA mappings, isolating common structural constraints from use-case-specific obligations and mandatory rules."
* ^status = #draft
* ^experimental = false

* contained ^slicing.discriminator[0].type = #type
* contained ^slicing.discriminator[=].path = "$this"
* contained ^slicing.rules = #closed
* contained contains medication 0..1
* contained[medication] only MHR_Medication

* extension contains
    Source_CDA_Document_Identifier named sourceCDADocumentId 0..1

* dispenseRequest.quantity.extension contains
    Medication_Dispense_Quantity_Description named quantityDescription 0..1

* dispenseRequest.quantity.extension[quantityDescription] ^short = "Quantity description"
* dispenseRequest.quantity.extension[quantityDescription] ^definition = "Human-readable quantity description (e.g. '30 tablets (1 month supply)') mapped from CDA entryRelationship act with SNOMED CT code 246205007 (Quantity)."

* identifier ^slicing.discriminator.type = #profile
* identifier ^slicing.discriminator.path = "$this"
* identifier ^slicing.rules = #open

* identifier contains AULocalPrescriptionIdentifier 0..1

* identifier[AULocalPrescriptionIdentifier] only $AULocalPrescriptionIdentifier

* medication[x] only Reference(MHR_Medication)
* medicationReference only Reference(MHR_Medication)
* medicationReference ^type[0].aggregation[+] = #contained
