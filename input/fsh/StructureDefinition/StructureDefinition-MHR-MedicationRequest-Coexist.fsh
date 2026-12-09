
Invariant: const-1-authoredOn-value-precision
Description: "The authoredOn date SHALL be precise to at least the day"
Severity: #error
Expression: "$this.hasValue() implies $this.toString().length() >= 10"
* requirements = "The authoredOn date precision is required in order to satisfy the population into the MHR RLS fields"

// ===============================================================================

Profile: MHR_MedicationRequest_Coexist
Parent: http://hl7.org.au/fhir/core/StructureDefinition/au-core-medicationrequest
Id: mhr-medicationrequest-coexist
Title: "MHR MedicationRequest Coexist"
Description: "This profile defines a preliminary MHR MedicationRequest structure and is derived from AU Core MedicationRequest. It supports coexistence of medication request data in both CDA and FHIR formats and ensures proper indexing and retrieval within the MHR system."
* ^purpose = "The purpose of this profile is to represent medication requests in the MHR system to support indexing and retrieval mechanisms necessary for the coexistence of CDA and FHIR format artefacts."
* ^status = #draft
* ^experimental = false

* contained 5..5
* contained ^slicing.discriminator[0].type = #type
* contained ^slicing.discriminator[=].path = "$this"
* contained ^slicing.rules = #closed

* contained contains medication 1..1 and
    encounter 1..1 and
    organization 1..1 and
    practitioner 1..1 and
    practitionerRole 1..1

* contained[medication] only MHR_Medication_Coexist
* contained[medication] MS
* contained[medication] ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate
* contained[medication] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* contained[medication] ^extension[$obligation][+].extension[code].valueCode = #SHALL:handle
* contained[medication] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* contained[encounter] only MHR_Encounter_Coexist
* contained[encounter] ^short = "Encounter used to support MHR indexing and retrieval mechanisms"
* contained[encounter] MS
* contained[encounter] ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate
* contained[encounter] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* contained[encounter] ^extension[$obligation][+].extension[code].valueCode = #SHALL:handle
* contained[encounter] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* contained[organization] only MHR_Organization_Coexist
* contained[organization] ^short = "Organization used to support MHR indexing and retrieval mechanisms"
* contained[organization] MS
* contained[organization] ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate
* contained[organization] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* contained[organization] ^extension[$obligation][+].extension[code].valueCode = #SHALL:handle
* contained[organization] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* contained[practitioner] only MHR_Practitioner_Coexist
* contained[practitioner] ^short = "Practitioner used to support MHR indexing and retrieval mechanisms"
* contained[practitioner] MS
* contained[practitioner] ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate
* contained[practitioner] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* contained[practitioner] ^extension[$obligation][+].extension[code].valueCode = #SHALL:handle
* contained[practitioner] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* contained[practitionerRole] only MHR_PractitionerRole_Coexist
* contained[practitionerRole] ^short = "PractitionerRole used to support MHR indexing and retrieval mechanisms"
* contained[practitionerRole] MS
* contained[practitionerRole] ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate
* contained[practitionerRole] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* contained[practitionerRole] ^extension[$obligation][+].extension[code].valueCode = #SHALL:handle
* contained[practitionerRole] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder
* contained[practitionerRole] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* dispenseRequest.quantity.extension contains
    Medication_Dispense_Quantity_Description named quantityDescription 0..1

* dispenseRequest.quantity.extension[quantityDescription] ^short = "Quantity description"
* dispenseRequest.quantity.extension[quantityDescription] ^definition = "Human-readable quantity description (e.g. '30 tablets (1 month supply)') mapped from CDA entryRelationship act with SNOMED CT code 246205007 (Quantity)."
* dispenseRequest.quantity.extension[quantityDescription] MS
* dispenseRequest.quantity.extension[quantityDescription] ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* dispenseRequest.quantity.extension[quantityDescription] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* dispenseRequest.quantity.extension[quantityDescription] ^extension[$obligation][+].extension[code].valueCode = #SHALL:handle
* dispenseRequest.quantity.extension[quantityDescription] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder


* identifier ^slicing.discriminator[0].type = #profile
* identifier ^slicing.discriminator[0].path = "$this"
* identifier ^slicing.rules = #open

* identifier contains 
    AULocalPrescriptionIdentifier 0..1 and 
    MHR_Information_Instance_Identifier 1..1 and 
    MHR_Information_Set_Identifier 0..1

* identifier[AULocalPrescriptionIdentifier] only $AULocalPrescriptionIdentifier
* identifier[AULocalPrescriptionIdentifier] MS
* identifier[AULocalPrescriptionIdentifier] ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* identifier[AULocalPrescriptionIdentifier] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* identifier[AULocalPrescriptionIdentifier] ^extension[$obligation][+].extension[code].valueCode = #SHALL:handle
* identifier[AULocalPrescriptionIdentifier] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* identifier[MHR_Information_Instance_Identifier] only MHR_Information_Instance_Identifier
* identifier[MHR_Information_Instance_Identifier] MS
* identifier[MHR_Information_Instance_Identifier] ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate
* identifier[MHR_Information_Instance_Identifier] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* identifier[MHR_Information_Instance_Identifier] ^extension[$obligation][+].extension[code].valueCode = #SHALL:handle
* identifier[MHR_Information_Instance_Identifier] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* identifier[MHR_Information_Set_Identifier] only MHR_Information_Set_Identifier
* identifier[MHR_Information_Set_Identifier] MS
* identifier[MHR_Information_Set_Identifier] ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* identifier[MHR_Information_Set_Identifier] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* identifier[MHR_Information_Set_Identifier] ^extension[$obligation][+].extension[code].valueCode = #SHALL:handle
* identifier[MHR_Information_Set_Identifier] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* medication[x] only Reference(MHR_Medication_Coexist)
* medication[x] MS

* medicationReference 1..
* medicationReference MS
* medicationReference only Reference(MHR_Medication_Coexist)
* medicationReference ^type[0].aggregation[+] = #contained

* subject.identifier 1..1
* subject.identifier only $IHIprofile
* subject.identifier MS
* subject.identifier ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate
* subject.identifier ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* subject.identifier ^extension[$obligation][+].extension[code].valueCode = #SHALL:handle
* subject.identifier ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* subject MS

* encounter 1..1
* encounter only Reference(MHR_Encounter_Coexist)
* encounter ^type[0].aggregation[+] = #contained

* encounter MS

* status MS

* reasonCode.text MS
* reasonCode.text ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* reasonCode.text ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* reasonCode.text ^extension[$obligation][+].extension[code].valueCode = #SHALL:handle
* reasonCode.text ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* note.text MS
* note.text ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* note.text ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* note.text ^extension[$obligation][+].extension[code].valueCode = #SHALL:handle
* note.text ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* dosageInstruction.text MS

* dosageInstruction.route MS
* dosageInstruction.route ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* dosageInstruction.route ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* dosageInstruction.route ^extension[$obligation][+].extension[code].valueCode = #SHALL:handle
* dosageInstruction.route ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* dispenseRequest.numberOfRepeatsAllowed MS
* dispenseRequest.numberOfRepeatsAllowed ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* dispenseRequest.numberOfRepeatsAllowed ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* dispenseRequest.numberOfRepeatsAllowed ^extension[$obligation][+].extension[code].valueCode = #SHALL:handle
* dispenseRequest.numberOfRepeatsAllowed ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* dispenseRequest.dispenseInterval MS
* dispenseRequest.dispenseInterval ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* dispenseRequest.dispenseInterval ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* dispenseRequest.dispenseInterval ^extension[$obligation][+].extension[code].valueCode = #SHALL:handle
* dispenseRequest.dispenseInterval ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* dispenseRequest.validityPeriod 1..1
* dispenseRequest.validityPeriod MS
* dispenseRequest.validityPeriod ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* dispenseRequest.validityPeriod ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* dispenseRequest.validityPeriod ^extension[$obligation][+].extension[code].valueCode = #SHALL:handle
* dispenseRequest.validityPeriod ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* dispenseRequest.validityPeriod.end 1..1
* dispenseRequest.validityPeriod.end MS
* dispenseRequest.validityPeriod.end ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* dispenseRequest.validityPeriod.end ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* dispenseRequest.validityPeriod.end ^extension[$obligation][+].extension[code].valueCode = #SHALL:handle
* dispenseRequest.validityPeriod.end ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* substitution.allowed[x] MS
* substitution.allowed[x] ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* substitution.allowed[x] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* substitution.allowed[x] ^extension[$obligation][+].extension[code].valueCode = #SHALL:handle
* substitution.allowed[x] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* authoredOn MS
* authoredOn ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* authoredOn ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* authoredOn ^extension[$obligation][+].extension[code].valueCode = #SHALL:handle
* authoredOn ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder
* authoredOn obeys const-1-authoredOn-value-precision

* requester MS
* requester only Reference(MHR_PractitionerRole_Coexist)
* requester ^type[0].aggregation[+] = #contained
* requester ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate
* requester ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* requester ^extension[$obligation][+].extension[code].valueCode = #SHALL:handle
* requester ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder
