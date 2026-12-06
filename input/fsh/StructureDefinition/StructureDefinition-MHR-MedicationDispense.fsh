
Invariant: const-1-whenhandedover-value-precision
Description: "The whenHandedOver date SHALL be precise to at least the day"
Severity: #error
Expression: "$this.hasValue() implies $this.toString().length() >= 10"
* requirements = "The whenHandedOver date precision is required in order to satisfy the population into the MHR RLS fields"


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

* contained 3..3
* contained ^slicing.discriminator[0].type = #type
* contained ^slicing.discriminator[=].path = "$this"
* contained ^slicing.rules = #closed

* contained contains medication 1..1 and
    encounter 1..1 and
    organization 1..1

* contained[medication] only MHR_Medication
* contained[medication] MS
* contained[medication] ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate
* contained[medication] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* contained[medication] ^extension[$obligation][+].extension[code].valueCode = #SHALL:handle
* contained[medication] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* contained[encounter] only MHR_EncounterXDSb
* contained[encounter] ^short = "Encounter used to support MHR indexing and retrieval mechanisms"
* contained[encounter] MS
* contained[encounter] ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate
* contained[encounter] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* contained[encounter] ^extension[$obligation][+].extension[code].valueCode = #SHALL:handle
* contained[encounter] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* contained[organization] only MHR_OrganizationXDSb
* contained[organization] ^short = "Organization used to support MHR indexing and retrieval mechanisms"
* contained[organization] MS
* contained[organization] ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate
* contained[organization] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* contained[organization] ^extension[$obligation][+].extension[code].valueCode = #SHALL:handle
* contained[organization] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* extension contains
    Medication_Dispense_Unique_Prescription_Number_String named uniquePrescriptionNumber 0..1 and
    Medication_Dispense_Repeat_Status_Code named repeatStatus 0..1 and
    Medication_Dispense_Maximum_Number_Of_Repeats named maximumNumberOfRepeats 0..1
    // Source_CDA_Document_Identifier named sourceCDADocumentId 0..1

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

// * extension[sourceCDADocumentId] MS
// * extension[sourceCDADocumentId] ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
// * extension[sourceCDADocumentId] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
// * extension[sourceCDADocumentId] ^extension[$obligation][+].extension[code].valueCode = #SHALL:handle
// * extension[sourceCDADocumentId] ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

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

// NOTE: medication[x] already inherits an obligation pair from AU Core.
// SUSHI cannot cleanly add a second obligation pair alongside it without
// corrupting the output (see Medication.fsh note). Relying on inherited obligation.
* medication[x] only Reference(MHR_Medication)
* medication[x] MS

* medicationReference only Reference(MHR_Medication)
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
* context only Reference(MHR_EncounterXDSb)
* context ^type[0].aggregation[+] = #contained

* context MS
* context ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate-if-known
* context ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* context ^extension[$obligation][+].extension[code].valueCode = #SHALL:handle
* context ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

// NOTE: performer already inherits an obligation pair from AU Core. See
// Medication.fsh note for why a second obligation pair cannot be added cleanly.
* performer 1..*
* performer MS

* performer.actor.identifier 1..1
// * performer.actor.identifier only $HPIIprofile
* performer.actor.identifier MS
* performer.actor.identifier ^extension[$obligation][0].extension[code].valueCode = #SHALL:populate
* performer.actor.identifier ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_requester 
* performer.actor.identifier ^extension[$obligation][+].extension[code].valueCode = #SHALL:handle
* performer.actor.identifier ^extension[$obligation][=].extension[actor].valueCanonical = $Actor-MFAG_responder

* performer.actor MS

* status MS

* authorizingPrescription only Reference(MHR_MedicationRequest)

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
