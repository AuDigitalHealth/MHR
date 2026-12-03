// MHR MedicationDispense Profile
// Derived from AU Core MedicationDispense, provides common constraints intended
// for broader reuse across ADHA medication dispense mappings.

Profile: MHR_MedicationDispense
Parent: http://hl7.org.au/fhir/core/StructureDefinition/au-core-medicationdispense
Id: mhr-medicationdispense
Title: "MHR MedicationDispense"
Description: "This profile defines a preliminary MHR MedicationDispense structure and is derived from AU Core MedicationDispense. It supports native FHIR vendor systems as well as medication dispense data originating from CDA documents."
* ^purpose = "The purpose of this profile is to allow exchange of dispense content as a first-class resource with the My Health Record FHIR API Gateway."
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
    Medication_Dispense_Unique_Prescription_Number_String named uniquePrescriptionNumber 0..1 and
    Medication_Dispense_Repeat_Status_Code named repeatStatus 0..1 and
    Medication_Dispense_Maximum_Number_Of_Repeats named maximumNumberOfRepeats 0..1 and
    Source_CDA_Document_Identifier named sourceCDADocumentId 0..1

* identifier ^slicing.discriminator.type = #profile
* identifier ^slicing.discriminator.path = "$this"
* identifier ^slicing.rules = #open

* identifier contains localDispenseId 0..1
* identifier[localDispenseId] only $AULocalDispenseIdentifier

* identifier[localDispenseId] ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* identifier[localDispenseId] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* identifier[localDispenseId] ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* identifier[localDispenseId] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* medication[x] only Reference(MHR_Medication)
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

* context 1..1
* context only Reference(MHR_EncounterXDSb)
* context ^type[0].aggregation[+] = #contained

* context ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* context ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* context ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* context ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* performer 1..*
* performer.actor.identifier 1..1
// * performer.actor.identifier only $HPIIprofile
* performer.actor ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* performer.actor ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* performer.actor ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* performer.actor ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* status ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* status ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* status ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* status ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* authorizingPrescription only Reference(MHR_MedicationRequest)

* authorizingPrescription ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* authorizingPrescription ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* authorizingPrescription ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* authorizingPrescription ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* whenHandedOver 1..1
* whenHandedOver ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* whenHandedOver ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* whenHandedOver ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* whenHandedOver ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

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

* quantity.extension contains Medication_Dispense_Quantity_Description named quantityDescription 0..1

* quantity.extension[quantityDescription] ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* quantity.extension[quantityDescription] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* quantity.extension[quantityDescription] ^extension[$obligation][0].extension[code].valueCode = #SHALL:handle
* quantity.extension[quantityDescription] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder
