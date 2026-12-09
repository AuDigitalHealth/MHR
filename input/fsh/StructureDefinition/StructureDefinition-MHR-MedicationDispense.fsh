
Invariant: const-1-whenhandedover-value-precision
Description: "The whenHandedOver date SHALL be precise to at least the day"
Severity: #error
Expression: "$this.hasValue() implies $this.toString().length() >= 10"
* requirements = "The whenHandedOver date precision is required in order to satisfy the population into the MHR RLS fields"

//  ===============================================================================

Profile: MHR_MedicationDispense_Coexist
Parent: http://hl7.org.au/fhir/core/StructureDefinition/au-core-medicationdispense
Id: mhr-medicationdispense-coexist
Title: "MHR MedicationDispense Coexist"
Description: "This profile defines a preliminary MHR MedicationDispense structure and is derived from AU Core MedicationDispense. It supports coexistence of medication dispense data in both CDA and FHIR formats and ensures proper indexing and retrieval within the MHR system."
* ^purpose = "The purpose of this profile is to represent medication dispense events in the MHR system to support indexing and retrieval mechanisms necessary for the coexistence of CDA and FHIR format artefacts."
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

* contained[practitionerRole] only MHR_PractitionerRole_Coexist
* contained[practitionerRole] ^short = "PractitionerRole used to support MHR indexing and retrieval mechanisms"
* contained[practitionerRole] MS
* contained[practitionerRole] ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate
* contained[practitionerRole] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* contained[practitionerRole] ^extension[$obligation][+].extension[code].valueCode = #SHALL:handle
* contained[practitionerRole] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* extension contains
    Medication_Dispense_Unique_Prescription_Number_String named uniquePrescriptionNumber 0..1 and
    Medication_Dispense_Repeat_Status_Code named repeatStatus 0..1 and
    Medication_Dispense_Maximum_Number_Of_Repeats named maximumNumberOfRepeats 0..1

* extension[uniquePrescriptionNumber] MS
* extension[uniquePrescriptionNumber] ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* extension[uniquePrescriptionNumber] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* extension[uniquePrescriptionNumber] ^extension[$obligation][+].extension[code].valueCode = #SHALL:handle
* extension[uniquePrescriptionNumber] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* extension[repeatStatus] MS
* extension[repeatStatus] ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* extension[repeatStatus] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* extension[repeatStatus] ^extension[$obligation][+].extension[code].valueCode = #SHALL:handle
* extension[repeatStatus] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* extension[maximumNumberOfRepeats] MS
* extension[maximumNumberOfRepeats] ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* extension[maximumNumberOfRepeats] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* extension[maximumNumberOfRepeats] ^extension[$obligation][+].extension[code].valueCode = #SHALL:handle
* extension[maximumNumberOfRepeats] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* identifier ^slicing.discriminator.type = #profile
* identifier ^slicing.discriminator.path = "$this"
* identifier ^slicing.rules = #open

* identifier contains localDispenseId 0..1
* identifier[localDispenseId] only $AULocalDispenseIdentifier

* identifier[localDispenseId] MS
* identifier[localDispenseId] ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* identifier[localDispenseId] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* identifier[localDispenseId] ^extension[$obligation][+].extension[code].valueCode = #SHALL:handle
* identifier[localDispenseId] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* medication[x] only Reference(MHR_Medication_Coexist)
* medication[x] MS

* medicationReference only Reference(MHR_Medication_Coexist)
* medicationReference ^type[0].aggregation[+] = #contained

* medicationReference MS

* subject.identifier 1..1
* subject.identifier only $IHIprofile
* subject.identifier MS
* subject.identifier ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate
* subject.identifier ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* subject.identifier ^extension[$obligation][+].extension[code].valueCode = #SHALL:handle
* subject.identifier ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* subject MS

* context 1..1
* context only Reference(MHR_Encounter_Coexist)
* context ^type[0].aggregation[+] = #contained

* context MS
* context ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* context ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* context ^extension[$obligation][+].extension[code].valueCode = #SHALL:handle
* context ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* performer 1..1
* performer MS

* performer.actor only Reference(MHR_PractitionerRole_Coexist)
* performer.actor MS
* performer.actor ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate
* performer.actor ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* performer.actor ^extension[$obligation][+].extension[code].valueCode = #SHALL:handle
* performer.actor ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* status MS

* authorizingPrescription only Reference(MHR_MedicationRequest_Coexist)

* authorizingPrescription MS

* whenHandedOver 1..1
* whenHandedOver MS
* whenHandedOver ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* whenHandedOver ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* whenHandedOver ^extension[$obligation][+].extension[code].valueCode = #SHALL:handle
* whenHandedOver ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder
* whenHandedOver obeys const-1-whenhandedover-value-precision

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

* quantity.extension contains Medication_Dispense_Quantity_Description named quantityDescription 0..1

* quantity.extension[quantityDescription] MS
* quantity.extension[quantityDescription] ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* quantity.extension[quantityDescription] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* quantity.extension[quantityDescription] ^extension[$obligation][+].extension[code].valueCode = #SHALL:handle
* quantity.extension[quantityDescription] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder
