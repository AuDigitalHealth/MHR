// Inline Medication contained within the MedicationRequest below
Instance: med-lipitor-request-inline-1
InstanceOf: MHR_Medication_Coexist
Usage: #inline

* meta.profile[0] = Canonical(MHR_Medication_Coexist)

* code.coding[0].system = "http://snomed.info/sct"
* code.coding[0].code = #"27437011000036101"
* code.coding[0].display = "Atorvastatin 20 mg tablet, 30"

// * code.coding[1].system = "http://pbs.gov.au/code/item"
// * code.coding[1].code = #"8214H"
// * code.coding[1].display = "LIPITOR atorvastatin 20 mg tablet, 30"

* code.text = "Lipitor 20 mg tablet, 30"
* extension[genericName].valueString = "atorvastatin"
* extension[strength].valueString = "20 mg"
* extension[additionalTherapeuticGoodDetail].valueString = "White, oval, film-coated tablet engraved 'PD 156' on one side and '20' on the other"
* manufacturer.identifier.system = "http://pbs.gov.au/code/manufacturer"
* manufacturer.identifier.value = "AS"
* manufacturer.display = "Aspen Pharmacare Australia Pty Limited"
* form.coding[0].system = "http://snomed.info/sct"
* form.coding[0].code = #"421026006"
* form.coding[0].display = "Tablet"

// Contained Encounter
Instance: encounter-inline-example-1
InstanceOf: MHR_Encounter_Coexist
Usage: #inline

* meta.profile[0] = Canonical(MHR_Encounter_Coexist)
* status = #finished
* class = $v3-ActCode#AMB "ambulatory"
* serviceType = $HISOrganisationServiceTypeClassificationCS#8539-11 "Midwifery service"
* subject.identifier.type.coding[0].system = "http://terminology.hl7.org/CodeSystem/v2-0203"
* subject.identifier.type.coding[0].code = #"NI"
* subject.identifier.system = $IHIsystem
* subject.identifier.value = "8003608833357361"
* subject.display = "Example Patient"
* serviceProvider = Reference(organization-inline-example-1)

// Contained Organization
Instance: organization-inline-example-1
InstanceOf: MHR_Organization_Coexist
Usage: #inline

* meta.profile[0] = Canonical(MHR_Organization_Coexist)
* type = $ANZSIC-CS#8511 "General Practice Medical Services"
* name = "Example Organization"

// Contained Practitioner
Instance: practitioner-inline-example-2
InstanceOf: MHR_Practitioner_Coexist
Usage: #inline

* meta.profile[0] = Canonical(MHR_Practitioner_Coexist)
* identifier[hpii].value = "8003618233389278"
* name.family = "Devine"
* name.given[0] = "Frank"
* name.prefix[0] = "Dr" 

// contained PractitionerRole
Instance: practitionerrole-inline-example-2
InstanceOf: MHR_PractitionerRole_Coexist
Usage: #inline

* meta.profile[0] = Canonical(MHR_PractitionerRole_Coexist)
* practitioner = Reference(practitioner-inline-example-2)
* code = $SCT#768839008 "Consultant"
* specialty = $SCT#418002000 "Paediatric oncology"

// ---------------------------------------------------------------------------

Instance: medicationrequest-lipitor-example-1
InstanceOf: MHR_MedicationRequest_Coexist
Usage: #example
Title: "MedicationRequest Example - Lipitor Atorvastatin 20mg"
Description: "Example MedicationRequest for Lipitor (atorvastatin 20 mg tablet, 30) with 5 repeats allowed and a 7-month validity period. Represents a PBS-subsidised prescription for hyperlipidaemia with a 28-day dispense interval, generating 6 dispense events from 2026-01-12 to 2026-06-01."

* contained[medication] = med-lipitor-request-inline-1
* contained[encounter] = encounter-inline-example-1
* contained[organization] = organization-inline-example-1
* contained[practitioner] = practitioner-inline-example-2
* contained[practitionerRole] = practitionerrole-inline-example-2

* identifier[AULocalPrescriptionIdentifier].type.coding = $v2-0203-au#LPN "Local Prescription Number"
* identifier[AULocalPrescriptionIdentifier].system = "urn:oid:1.2.36.1.2001.1005.52"
* identifier[AULocalPrescriptionIdentifier].value = "PBS-LIP-20260112-001"
* identifier[AULocalPrescriptionIdentifier].assigner.display = "Not specified"

// Commented out as of Nov 2026 as the below made-up type coding will need to be created in consultation with the AU FHIR community.
// * identifier[MHR_Information_Instance_Identifier].type.coding = $v2-0203-au#III "Information Instance Identifier"
* identifier[MHR_Information_Instance_Identifier].system = $MHRInformationInstanceIdentifierSystem
* identifier[MHR_Information_Instance_Identifier].value = "2.25.302836700598455765556474351659180321001"

// Commented out as of Nov 2026 as the below made-up type coding will need to be created in consultation with the AU FHIR community.
// * identifier[MHR_Information_Set_Identifier].type.coding = $v2-0203-au#ISI "Information Set Identifier"
* identifier[MHR_Information_Set_Identifier].system = $MHRInformationSetIdentifierSystem
* identifier[MHR_Information_Set_Identifier].value = "2.25.12336700598455765556474351659180321001"

* meta.profile[0] = Canonical(MHR_MedicationRequest_Coexist)
* status = #active
* intent = #plan

* medicationReference = Reference(med-lipitor-request-inline-1)

* subject.identifier.type.coding[0].system = "http://terminology.hl7.org/CodeSystem/v2-0203"
* subject.identifier.type.coding[0].code = #"NI"
* subject.identifier.system = $IHIsystem
* subject.identifier.value = "8003608833357361"
* subject.display = "Example Patient"

* encounter = Reference(encounter-inline-example-1)

* authoredOn = "2026-01-12"

* requester = Reference(practitionerrole-inline-example-2)

* reasonCode.text = "Hyperlipidaemia"

* note.text = "PBS authority prescription for management of hyperlipidaemia. Long-term therapy anticipated."

* dosageInstruction[0].text = "Take 1 tablet once daily at the same time each day"
* dosageInstruction[0].route.coding[0].system = "http://snomed.info/sct"
* dosageInstruction[0].route.coding[0].code = #"26643006"
* dosageInstruction[0].route.coding[0].display = "Oral route"

* dispenseRequest.numberOfRepeatsAllowed = 5
* dispenseRequest.dispenseInterval = 28 'd'
* dispenseRequest.validityPeriod.start = "2026-01-12"
* dispenseRequest.validityPeriod.end = "2027-01-12"
* dispenseRequest.quantity.value = 30
* dispenseRequest.quantity.unit = "tablet"
* dispenseRequest.quantity.extension[quantityDescription].valueString = "30 tablets (1 month supply)"

* substitution.allowedCodeableConcept.coding[0].system = "http://terminology.hl7.org/CodeSystem/v3-substanceAdminSubstitution"
* substitution.allowedCodeableConcept.coding[0].code = #"TE"
* substitution.allowedCodeableConcept.coding[0].display = "therapeutic alternative"

// ---------------------------------------------------------------------------

Instance: medicationrequest-lipitor-example-2
InstanceOf: MHR_MedicationRequest_Coexist
Usage: #example
Title: "MedicationRequest Example - Lipitor Atorvastatin 20mg (superseding revision)"
Description: "Revision of medicationrequest-lipitor-example-1 that supersedes it, for example correcting the dosage instruction. The Information Instance Identifier has changed to a new value while the Information Set Identifier is unchanged, linking this revision to the same revision lineage as the superseded resource."

* contained[medication] = med-lipitor-request-inline-1
* contained[encounter] = encounter-inline-example-1
* contained[organization] = organization-inline-example-1
* contained[practitioner] = practitioner-inline-example-2
* contained[practitionerRole] = practitionerrole-inline-example-2

* identifier[AULocalPrescriptionIdentifier].type.coding = $v2-0203-au#LPN "Local Prescription Number"
* identifier[AULocalPrescriptionIdentifier].system = "urn:oid:1.2.36.1.2001.1005.52"
* identifier[AULocalPrescriptionIdentifier].value = "PBS-LIP-20260112-001"
* identifier[AULocalPrescriptionIdentifier].assigner.display = "Not specified"

// Commented out as of Nov 2026 as the below made-up type coding will need to be created in consultation with the AU FHIR community.
// * identifier[MHR_Information_Instance_Identifier].type.coding = $v2-0203-au#III "Information Instance Identifier"
* identifier[MHR_Information_Instance_Identifier].system = $MHRInformationInstanceIdentifierSystem
* identifier[MHR_Information_Instance_Identifier].value = "2.25.302836700598455765556474351659180321002"

// Commented out as of Nov 2026 as the below made-up type coding will need to be created in consultation with the AU FHIR community.
// * identifier[MHR_Information_Set_Identifier].type.coding = $v2-0203-au#ISI "Information Set Identifier"
* identifier[MHR_Information_Set_Identifier].system = $MHRInformationSetIdentifierSystem
* identifier[MHR_Information_Set_Identifier].value = "2.25.12336700598455765556474351659180321001"

* meta.profile[0] = Canonical(MHR_MedicationRequest_Coexist)
* status = #active
* intent = #plan

* medicationReference = Reference(med-lipitor-request-inline-1)

* subject.identifier.type.coding[0].system = "http://terminology.hl7.org/CodeSystem/v2-0203"
* subject.identifier.type.coding[0].code = #"NI"
* subject.identifier.system = $IHIsystem
* subject.identifier.value = "8003608833357361"
* subject.display = "Example Patient"

* encounter = Reference(encounter-inline-example-1)

* authoredOn = "2026-01-12"

* requester = Reference(practitionerrole-inline-example-2)

* reasonCode.text = "Hyperlipidaemia"

* note.text = "PBS authority prescription for management of hyperlipidaemia. Long-term therapy anticipated. Revision: dosage instruction corrected to twice daily."

* dosageInstruction[0].text = "Take 1 tablet twice daily, morning and evening"
* dosageInstruction[0].route.coding[0].system = "http://snomed.info/sct"
* dosageInstruction[0].route.coding[0].code = #"26643006"
* dosageInstruction[0].route.coding[0].display = "Oral route"

* dispenseRequest.numberOfRepeatsAllowed = 5
* dispenseRequest.dispenseInterval = 28 'd'
* dispenseRequest.validityPeriod.start = "2026-01-12"
* dispenseRequest.validityPeriod.end = "2027-01-12"
* dispenseRequest.quantity.value = 30
* dispenseRequest.quantity.unit = "tablet"
* dispenseRequest.quantity.extension[quantityDescription].valueString = "30 tablets (1 month supply)"

* substitution.allowedCodeableConcept.coding[0].system = "http://terminology.hl7.org/CodeSystem/v3-substanceAdminSubstitution"
* substitution.allowedCodeableConcept.coding[0].code = #"TE"
* substitution.allowedCodeableConcept.coding[0].display = "therapeutic alternative"
