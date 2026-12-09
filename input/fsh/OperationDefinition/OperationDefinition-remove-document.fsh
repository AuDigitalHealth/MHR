Instance: mhr-remove-document
InstanceOf: OperationDefinition
Title: "Remove Document"
Usage: #definition

* url = "http://digitalhealth.gov.au/fhir/mhr/OperationDefinition/mhr-remove-document"
* name = "MHR_Remove_Document"
* title = "MHR Remove Document"
* status = #draft
* kind = #operation
* experimental = false
* description = "The operation is used to logically remove a document from normal discovery and viewing for a patient, without performing a permanent delete. It is important to note that this only flags the document as removed within the MHR indexing and retrieval mechanisms and doesn't impact the resource held in the National Repository Service (NRS).Along with the patient's IHI and the document id, it is mandatory to supply the reason for removal."
* purpose = "The purpose of this operation is to logically remove a document from normal discovery and viewing for a patient, without performing a permanent delete."
* affectsState = true
* code = #remove-document
* resource = #Patient
* system = false
* type = true
* instance = false

// Input parameter - Patient Identifier
* parameter[+].name = #patientIdentifier
* parameter[=].use = #in
* parameter[=].min = 1
* parameter[=].max = "1"
* parameter[=].documentation = "The patient's Individual Healthcare Identifier (IHI) for the patient whose document is to be removed. The Identifier.system value **SHALL** be `http://ns.electronichealth.net.au/id/hi/ihi/1.0` and the Identifier.value **SHALL** contain the 16-digit IHI value."
* parameter[=].type = #Identifier

// Input parameter - Document ID
* parameter[+].name = #documentId
* parameter[=].use = #in
* parameter[=].min = 1
* parameter[=].max = "1"
* parameter[=].documentation = "The instance identifier of the document to be removed and **SHALL** be a globally unique identifier for the document within the MHR system."
* parameter[=].type = #string

// Input parameter - Removal Reason
* parameter[+].name = #removalReason
* parameter[=].use = #in
* parameter[=].min = 1
* parameter[=].max = "1"
* parameter[=].documentation = "The reason for removing the document. The value **SHALL** be one of the codes from the `DocumentReferenceRemovalReasonVS` value set."
* parameter[=].binding.strength = #required
* parameter[=].binding.valueSet = "http://digitalhealth.gov.au/fhir/cc/ValueSet/documentreference-removal-reason-vs"
* parameter[=].type = #code

// Output parameters

* parameter[+].name = #outcome
* parameter[=].use = #out
* parameter[=].min = 0
* parameter[=].max = "1"
* parameter[=].documentation = "OperationOutcome resource containing any errors or warnings"
* parameter[=].type = #OperationOutcome