// Inline Medication contained within the MedicationRequest below
Instance: med-lipitor-request-inline-1
InstanceOf: Common_Medication
Usage: #inline

* meta.profile[0] = Canonical(Common_Medication)
* code.coding[0].system = "http://snomed.info/sct"
* code.coding[0].code = #"27437011000036101"
* code.coding[0].display = "Atorvastatin 20 mg tablet, 30"
* code.coding[1].system = "http://pbs.gov.au/code/item"
* code.coding[1].code = #"8214H"
* code.coding[1].display = "LIPITOR atorvastatin 20 mg tablet, 30"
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

// ---------------------------------------------------------------------------

Instance: medicationrequest-lipitor-example-1
InstanceOf: Common_MedicationRequest
Usage: #example
Title: "MedicationRequest Example - Lipitor Atorvastatin 20mg"
Description: "Example MedicationRequest for Lipitor (atorvastatin 20 mg tablet, 30) with 5 repeats allowed and a 7-month validity period. Represents a PBS-subsidised prescription for hyperlipidaemia with a 28-day dispense interval, generating 6 dispense events from 2026-01-12 to 2026-06-01."

* contained[medication] = med-lipitor-request-inline-1

* extension[sourceCDADocumentId].valueIdentifier.type = $ADHAIdentifierTypeCS#CDII "CDA Instance Identifier"
* extension[sourceCDADocumentId].valueIdentifier.system = "urn:ietf:rfc:3986"
* extension[sourceCDADocumentId].valueIdentifier.value = "urn:oid:2.25.302836700598455765556474351659180321001"
* extension[sourceCDADocumentId].valueIdentifier.assigner.identifier.system = "urn:ietf:rfc:3986"
* extension[sourceCDADocumentId].valueIdentifier.assigner.identifier.value = "urn:oid:1.2.36.1.2001.1007.10.8003640002000050"
* extension[sourceCDADocumentId].valueIdentifier.assigner.display = "PCEHR Assigned Identifier - Repository"

* identifier[AULocalPrescriptionIdentifier].type.coding[0].system = "http://terminology.hl7.org.au/CodeSystem/v2-0203"
* identifier[AULocalPrescriptionIdentifier].type.coding[0].code = #"LPN"
* identifier[AULocalPrescriptionIdentifier].type.coding[0].display = "Local Prescription Number"
* identifier[AULocalPrescriptionIdentifier].system = "urn:oid:1.2.36.1.2001.1005.52"
* identifier[AULocalPrescriptionIdentifier].value = "PBS-LIP-20260112-001"
* identifier[AULocalPrescriptionIdentifier].assigner.display = "Not specified"

* meta.profile[0] = Canonical(Common_MedicationRequest)
* status = #active
* intent = #plan

* medicationReference = Reference(med-lipitor-request-inline-1)

* subject.identifier.type.coding[0].system = "http://terminology.hl7.org/CodeSystem/v2-0203"
* subject.identifier.type.coding[0].code = #"NI"
* subject.identifier.system = $IHIsystem
* subject.identifier.value = "8003608833357361"
* subject.display = "Example Patient"

* authoredOn = "2026-01-12"

* requester.identifier.system = "http://ns.electronichealth.net.au/id/hi/hpii/1.0"
* requester.identifier.value = "8003619900041243"
* requester.display = "Dr. Jane Smith"

* reasonCode.text = "Hyperlipidaemia"

* note.text = "PBS authority prescription for management of hyperlipidaemia. Long-term therapy anticipated."

* dosageInstruction[0].text = "Take 1 tablet once daily at the same time each day"
* dosageInstruction[0].route.coding[0].system = "http://snomed.info/sct"
* dosageInstruction[0].route.coding[0].code = #"26643006"
* dosageInstruction[0].route.coding[0].display = "Oral route"

* dispenseRequest.numberOfRepeatsAllowed = 5
* dispenseRequest.dispenseInterval = 20 'd'
* dispenseRequest.validityPeriod.start = "2026-01-12"
* dispenseRequest.validityPeriod.end = "2027-01-12"
* dispenseRequest.quantity.value = 30
* dispenseRequest.quantity.unit = "tablet"
* dispenseRequest.quantity.extension[quantityDescription].valueString = "30 tablets (1 month supply)"

* substitution.allowedCodeableConcept.coding[0].system = "http://terminology.hl7.org/CodeSystem/v3-substanceAdminSubstitution"
* substitution.allowedCodeableConcept.coding[0].code = #"TE"
* substitution.allowedCodeableConcept.coding[0].display = "therapeutic alternative"
