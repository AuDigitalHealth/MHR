// ---------------------------------------------------------------------------
// Inline MHR Medication — Lipitor atorvastatin 20 mg tablet, 30
// Used by the text-based representation example below.
// InstanceOf: MHR_Medication_Coexist is required by contained[medication] constraint
// in MHR_Medication_CoexistDispense.
// ---------------------------------------------------------------------------

Instance: med-lipitor-disp-inline-1
InstanceOf: MHR_Medication_Coexist
Usage: #inline

// MHR_Medication_Coexist named extension slices (AU Base extensions)
* extension[genericName].valueString = "atorvastatin"
* extension[strength].valueString = "20 mg"

// MHR_Medication_Coexist named extension slices (ADHA extensions)
* extension[additionalTherapeuticGoodDetail].valueString = "White, oval, film-coated tablet engraved 'PD 156' on one side and '20' on the other"

* code.coding[0].system = "http://snomed.info/sct"
* code.coding[0].code = #27437011000036101
* code.coding[0].display = "Atorvastatin 20 mg tablet, 30"

// * code.coding[1].system = "http://pbs.gov.au/code/item"
// * code.coding[1].code = #8214H
// * code.coding[1].display = "LIPITOR atorvastatin 20 mg tablet, 30"

* code.text = "Lipitor 20 mg tablet, 30"

* status = #active

* manufacturer.identifier.system = "http://pbs.gov.au/code/manufacturer"
* manufacturer.identifier.value = "AS"
* manufacturer.display = "Aspen Pharmacare Australia Pty Limited"

* form.coding[0].system = "http://snomed.info/sct"
* form.coding[0].code = #421026006
* form.coding[0].display = "Tablet"

// Contained Encounter
Instance: encounter-inline-example-2
InstanceOf: MHR_Encounter_Coexist
Usage: #inline

* meta.profile[0] = Canonical(MHR_Encounter_Coexist)
* status = #finished
* class = $v3-ActCode#IMP "inpatient encounter"
* serviceType = $HISOrganisationServiceTypeClassificationCS#8512-12 "Psychiatry service"
* subject.identifier.type.coding[0].system = "http://terminology.hl7.org/CodeSystem/v2-0203"
* subject.identifier.type.coding[0].code = #"NI"
* subject.identifier.system = $IHIsystem
* subject.identifier.value = "8003608833357361"
* subject.display = "Example Patient"
* serviceProvider = Reference(organization-inline-example-2)

// Contained Organization
Instance: organization-inline-example-2
InstanceOf: MHR_Organization_Coexist
Usage: #inline

* meta.profile[0] = Canonical(MHR_Organization_Coexist)
* type = $ANZSIC-CS#8402 "Psychiatric Hospitals"
* name = "Example Organization"

// Contained Practitioner
Instance: practitioner-inline-example-1
InstanceOf: MHR_Practitioner_Coexist
Usage: #inline

* meta.profile[0] = Canonical(MHR_Practitioner_Coexist)
* identifier[hpii].value = "8003613233384668"
* name.family = "Ford"
* name.given[0] = "Dean"
* name.prefix[0] = "Mr"

// contained PractitionerRole
Instance: practitionerrole-inline-example-1
InstanceOf: MHR_PractitionerRole_Coexist
Usage: #inline

* meta.profile[0] = Canonical(MHR_PractitionerRole_Coexist)
* practitioner = Reference(practitioner-inline-example-1)
* code = $SCT#405279007 "Attending physician"
* specialty = $SCT#23861000087105 "Adult dermatology"

// ---------------------------------------------------------------------------
// MHR MedicationDispense — Lipitor 20mg (text-based representation)
// Dispense quantity is represented using the Medication Dispense Quantity
// Description extension (as string) rather than structured Quantity data.
// ---------------------------------------------------------------------------

Instance: medicationdispense-lipitor-example-1
InstanceOf: MHR_MedicationDispense_Coexist
Usage: #example
Title: "MHR MedicationDispense Example - Lipitor 20mg"
Description: "Example MHR MedicationDispense for Lipitor (atorvastatin 20 mg tablet, 30),  SNOMED CT code 27437011000036101. Demonstrates text-based quantity representation using the ADHA Medication Dispense Quantity Description extension in place of structured quantity data."

* contained[medication] = med-lipitor-disp-inline-1
* contained[encounter] = encounter-inline-example-2
* contained[organization] = organization-inline-example-2
* contained[practitioner] = practitioner-inline-example-1
* contained[practitionerRole] = practitionerrole-inline-example-1

// * extension[sourceCDADocumentId].valueIdentifier.type = $ADHAIdentifierTypeCS#CDII "CDA Instance Identifier"
// * extension[sourceCDADocumentId].valueIdentifier.system = "urn:ietf:rfc:3986"
// * extension[sourceCDADocumentId].valueIdentifier.value = "urn:oid:2.25.112233445566778899001122334455667788"
// * extension[sourceCDADocumentId].valueIdentifier.assigner.identifier.system = "urn:ietf:rfc:3986"
// * extension[sourceCDADocumentId].valueIdentifier.assigner.identifier.value = "urn:oid:1.2.36.1.2001.1007.10.8003640002000050"
// * extension[sourceCDADocumentId].valueIdentifier.assigner.display = "PCEHR Assigned Identifier - Repository"

* identifier[localDispenseId].type.coding[0].system = "http://terminology.hl7.org.au/CodeSystem/v2-0203"
* identifier[localDispenseId].type.coding[0].code = #LDI
* identifier[localDispenseId].type.coding[0].display = "Local Dispense Identifier"
* identifier[localDispenseId].system = "urn:oid:1.2.36.1.2001.1005.52"
* identifier[localDispenseId].value = "DISP-2026-LIP-001"
* identifier[localDispenseId].assigner.display = "Not specified"

* status = #completed

* medicationReference = Reference(med-lipitor-disp-inline-1)

* subject.identifier.type.coding[0].system = "http://terminology.hl7.org/CodeSystem/v2-0203"
* subject.identifier.type.coding[0].code = #NI
* subject.identifier.system = $IHIsystem
* subject.identifier.value = "8003608833357361"
* subject.display = "Example Patient"

* context = Reference(encounter-inline-example-2)

* performer.actor = Reference(practitionerrole-inline-example-1)

// Text-based representation — human-readable quantity description string
* quantity.extension[quantityDescription].valueString = "30 tablets"
* extension[maximumNumberOfRepeats].valueUnsignedInt = 5

* whenHandedOver = "2026-06-04T10:00:00+10:00"

* dosageInstruction[0].text = "Take 1 tablet once daily at the same time each day"

* substitution.wasSubstituted = false
