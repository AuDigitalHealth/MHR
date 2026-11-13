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

* . ^extension[$obligation][0].extension[code].valueCode = #SHALL:persist
* . ^extension[$obligation][=].extension[actor].valueCanonical = $MHR_FHIR_API_Gateway

* contained 1..1
* contained ^slicing.discriminator[0].type = #type
* contained ^slicing.discriminator[=].path = "$this"
* contained ^slicing.rules = #closed
* contained contains medication 1..1
* contained[medication] only MHR_Medication

* extension contains
    Source_CDA_Document_Identifier named sourceCDADocumentId 0..1

* dispenseRequest.quantity.extension contains
    Medication_Dispense_Quantity_Description named quantityDescription 0..1

* dispenseRequest.quantity.extension[quantityDescription] ^short = "Quantity description"
* dispenseRequest.quantity.extension[quantityDescription] ^definition = "Human-readable quantity description (e.g. '30 tablets (1 month supply)') mapped from CDA entryRelationship act with SNOMED CT code 246205007 (Quantity)."
* dispenseRequest.quantity.extension[quantityDescription] ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* dispenseRequest.quantity.extension[quantityDescription] ^extension[$obligation][=].extension[actor].valueCanonical = $MHR_FHIR_Client
* dispenseRequest.quantity.extension[quantityDescription] ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* dispenseRequest.quantity.extension[quantityDescription] ^extension[$obligation][=].extension[actor].valueCanonical = $MHR_FHIR_API_Gateway


* identifier ^slicing.discriminator.type = #profile
* identifier ^slicing.discriminator.path = "$this"
* identifier ^slicing.rules = #open

* identifier contains 
    AULocalPrescriptionIdentifier 0..1 and 
    MHR_Information_Instance_Identifier 1..1 and 
    MHR_Information_Set_Identifier 0..1

* identifier[AULocalPrescriptionIdentifier] only $AULocalPrescriptionIdentifier
* identifier[AULocalPrescriptionIdentifier] ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* identifier[AULocalPrescriptionIdentifier] ^extension[$obligation][=].extension[actor].valueCanonical = $MHR_FHIR_Client
* identifier[AULocalPrescriptionIdentifier] ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* identifier[AULocalPrescriptionIdentifier] ^extension[$obligation][=].extension[actor].valueCanonical = $MHR_FHIR_API_Gateway

* identifier[MHR_Information_Instance_Identifier] only MHR_Information_Instance_Identifier
* identifier[MHR_Information_Instance_Identifier] ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate
* identifier[MHR_Information_Instance_Identifier] ^extension[$obligation][=].extension[actor].valueCanonical = $MHR_FHIR_Client
* identifier[MHR_Information_Instance_Identifier] ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* identifier[MHR_Information_Instance_Identifier] ^extension[$obligation][=].extension[actor].valueCanonical = $MHR_FHIR_API_Gateway

* identifier[MHR_Information_Set_Identifier] only MHR_Information_Set_Identifier
* identifier[MHR_Information_Set_Identifier] ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* identifier[MHR_Information_Set_Identifier] ^extension[$obligation][=].extension[actor].valueCanonical = $MHR_FHIR_Client
* identifier[MHR_Information_Set_Identifier] ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* identifier[MHR_Information_Set_Identifier] ^extension[$obligation][=].extension[actor].valueCanonical = $MHR_FHIR_API_Gateway

* medication[x] only Reference(MHR_Medication)
* medicationReference 1..
* medicationReference only Reference(MHR_Medication)
* medicationReference ^type[0].aggregation[+] = #contained

* medicationReference ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* medicationReference ^extension[$obligation][=].extension[actor].valueCanonical = $MHR_FHIR_Client
* medicationReference ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* medicationReference ^extension[$obligation][=].extension[actor].valueCanonical = $MHR_FHIR_API_Gateway

* subject ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate
* subject ^extension[$obligation][=].extension[actor].valueCanonical = $MHR_FHIR_Client
* subject ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* subject ^extension[$obligation][=].extension[actor].valueCanonical = $MHR_FHIR_API_Gateway

* status ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* status ^extension[$obligation][=].extension[actor].valueCanonical = $MHR_FHIR_Client
* status ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* status ^extension[$obligation][=].extension[actor].valueCanonical = $MHR_FHIR_API_Gateway

* reasonCode.text ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* reasonCode.text ^extension[$obligation][=].extension[actor].valueCanonical = $MHR_FHIR_Client
* reasonCode.text ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* reasonCode.text ^extension[$obligation][=].extension[actor].valueCanonical = $MHR_FHIR_API_Gateway

* note.text ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* note.text ^extension[$obligation][=].extension[actor].valueCanonical = $MHR_FHIR_Client
* note.text ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* note.text ^extension[$obligation][=].extension[actor].valueCanonical = $MHR_FHIR_API_Gateway

* dosageInstruction.text ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* dosageInstruction.text ^extension[$obligation][=].extension[actor].valueCanonical = $MHR_FHIR_Client
* dosageInstruction.text ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* dosageInstruction.text ^extension[$obligation][=].extension[actor].valueCanonical = $MHR_FHIR_API_Gateway

* dosageInstruction.route ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* dosageInstruction.route ^extension[$obligation][=].extension[actor].valueCanonical = $MHR_FHIR_Client
* dosageInstruction.route ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* dosageInstruction.route ^extension[$obligation][=].extension[actor].valueCanonical = $MHR_FHIR_API_Gateway

* dispenseRequest.numberOfRepeatsAllowed ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* dispenseRequest.numberOfRepeatsAllowed ^extension[$obligation][=].extension[actor].valueCanonical = $MHR_FHIR_Client
* dispenseRequest.numberOfRepeatsAllowed ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* dispenseRequest.numberOfRepeatsAllowed ^extension[$obligation][=].extension[actor].valueCanonical = $MHR_FHIR_API_Gateway

* dispenseRequest.dispenseInterval ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* dispenseRequest.dispenseInterval ^extension[$obligation][=].extension[actor].valueCanonical = $MHR_FHIR_Client
* dispenseRequest.dispenseInterval ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* dispenseRequest.dispenseInterval ^extension[$obligation][=].extension[actor].valueCanonical = $MHR_FHIR_API_Gateway

* dispenseRequest.validityPeriod 1..1
* dispenseRequest.validityPeriod.end 1..1
* dispenseRequest.validityPeriod.end ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* dispenseRequest.validityPeriod.end ^extension[$obligation][=].extension[actor].valueCanonical = $MHR_FHIR_Client
* dispenseRequest.validityPeriod.end ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* dispenseRequest.validityPeriod.end ^extension[$obligation][=].extension[actor].valueCanonical = $MHR_FHIR_API_Gateway

* substitution.allowed[x] ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* substitution.allowed[x] ^extension[$obligation][=].extension[actor].valueCanonical = $MHR_FHIR_Client
* substitution.allowed[x] ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* substitution.allowed[x] ^extension[$obligation][=].extension[actor].valueCanonical = $MHR_FHIR_API_Gateway

* authoredOn ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* authoredOn ^extension[$obligation][=].extension[actor].valueCanonical = $MHR_FHIR_Client
* authoredOn ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* authoredOn ^extension[$obligation][=].extension[actor].valueCanonical = $MHR_FHIR_API_Gateway

* requester ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* requester ^extension[$obligation][=].extension[actor].valueCanonical = $MHR_FHIR_Client
* requester ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* requester ^extension[$obligation][=].extension[actor].valueCanonical = $MHR_FHIR_API_Gateway