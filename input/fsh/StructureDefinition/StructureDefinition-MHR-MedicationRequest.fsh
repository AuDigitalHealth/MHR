// MHR MedicationRequest Profile
// Derived from AU Core MedicationRequest, provides common constraints intended
// for broader reuse across ADHA medication request mappings.

Profile: MHR_MedicationRequest
Parent: http://hl7.org.au/fhir/core/StructureDefinition/au-core-medicationrequest
Id: mhr-medicationrequest
Title: "MHR MedicationRequest"
Description: "This profile defines a preliminary MHR MedicationRequest structure and is derived from AU Core MedicationRequest. It supports native FHIR vendor systems as well as medication prescription data originating from CDA documents."
* ^purpose = "The purpose of this profile is to allow exchange of prescription content as a first-class resource with the My Health Record FHIR API Gateway."
* ^status = #draft
* ^experimental = true

* . ^extension[$obligation][0].extension[code].valueCode = #SHALL:persist
* . ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* contained 3..3
* contained ^slicing.discriminator[0].type = #type
* contained ^slicing.discriminator[=].path = "$this"
* contained ^slicing.rules = #closed

* contained contains medication 1..1 and
    encounter 1..1 and
    organization 1..1

* contained[medication] only MHR_Medication
* contained[encounter] only MHR_EncounterXDSb
* contained[encounter] ^short = "Encounter used to populate MHR XDS.b metadata fields"
* contained[organization] only MHR_OrganizationXDSb
* contained[organization] ^short = "Organization used to populate MHR XDS.b metadata fields"

* extension contains
    Source_CDA_Document_Identifier named sourceCDADocumentId 0..1

* dispenseRequest.quantity.extension contains
    Medication_Dispense_Quantity_Description named quantityDescription 0..1

* dispenseRequest.quantity.extension[quantityDescription] ^short = "Quantity description"
* dispenseRequest.quantity.extension[quantityDescription] ^definition = "Human-readable quantity description (e.g. '30 tablets (1 month supply)') mapped from CDA entryRelationship act with SNOMED CT code 246205007 (Quantity)."
* dispenseRequest.quantity.extension[quantityDescription] ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* dispenseRequest.quantity.extension[quantityDescription] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* dispenseRequest.quantity.extension[quantityDescription] ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* dispenseRequest.quantity.extension[quantityDescription] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder


* identifier ^slicing.discriminator[0].type = #profile
* identifier ^slicing.discriminator[0].path = "$this"
* identifier ^slicing.rules = #open

* identifier contains 
    AULocalPrescriptionIdentifier 0..1 and 
    MHR_Information_Instance_Identifier 1..1 and 
    MHR_Information_Set_Identifier 0..1

* identifier[AULocalPrescriptionIdentifier] only $AULocalPrescriptionIdentifier
* identifier[AULocalPrescriptionIdentifier] ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* identifier[AULocalPrescriptionIdentifier] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* identifier[AULocalPrescriptionIdentifier] ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* identifier[AULocalPrescriptionIdentifier] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* identifier[MHR_Information_Instance_Identifier] only MHR_Information_Instance_Identifier
* identifier[MHR_Information_Instance_Identifier] ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate
* identifier[MHR_Information_Instance_Identifier] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* identifier[MHR_Information_Instance_Identifier] ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* identifier[MHR_Information_Instance_Identifier] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* identifier[MHR_Information_Set_Identifier] only MHR_Information_Set_Identifier
* identifier[MHR_Information_Set_Identifier] ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* identifier[MHR_Information_Set_Identifier] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* identifier[MHR_Information_Set_Identifier] ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* identifier[MHR_Information_Set_Identifier] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* medication[x] only Reference(MHR_Medication)
* medicationReference 1..
* medicationReference only Reference(MHR_Medication)
* medicationReference ^type[0].aggregation[+] = #contained

* medicationReference ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* medicationReference ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* medicationReference ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* medicationReference ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* subject.identifier 1..1
* subject.identifier only $IHIprofile
* subject ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate
* subject ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* subject ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* subject ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* encounter 1..1
* encounter only Reference(MHR_EncounterXDSb)
* encounter ^type[0].aggregation[+] = #contained

* encounter ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* encounter ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* encounter ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* encounter ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* status ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* status ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* status ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* status ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* reasonCode.text ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* reasonCode.text ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* reasonCode.text ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* reasonCode.text ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* note.text ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* note.text ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* note.text ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* note.text ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* dosageInstruction.text ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* dosageInstruction.text ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* dosageInstruction.text ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* dosageInstruction.text ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* dosageInstruction.route ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* dosageInstruction.route ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* dosageInstruction.route ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* dosageInstruction.route ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* dispenseRequest.numberOfRepeatsAllowed ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* dispenseRequest.numberOfRepeatsAllowed ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* dispenseRequest.numberOfRepeatsAllowed ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* dispenseRequest.numberOfRepeatsAllowed ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* dispenseRequest.dispenseInterval ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* dispenseRequest.dispenseInterval ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* dispenseRequest.dispenseInterval ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* dispenseRequest.dispenseInterval ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* dispenseRequest.validityPeriod 1..1
* dispenseRequest.validityPeriod.end 1..1
* dispenseRequest.validityPeriod.end ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* dispenseRequest.validityPeriod.end ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* dispenseRequest.validityPeriod.end ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* dispenseRequest.validityPeriod.end ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* substitution.allowed[x] ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* substitution.allowed[x] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* substitution.allowed[x] ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* substitution.allowed[x] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* authoredOn ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* authoredOn ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* authoredOn ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* authoredOn ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* requester.identifier 1..1
// * requester.identifier only $HPIIprofile
* requester ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* requester ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* requester ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* requester ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder
