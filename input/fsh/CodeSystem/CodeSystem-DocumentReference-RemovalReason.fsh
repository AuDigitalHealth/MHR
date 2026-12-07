// Code system for the reason a DocumentReference has been flagged as removed.
// Populated into the removalReason sub-extension of document-business-state. Business
// meanings below are inferred from the actor restriction and the related MHR-aligned
// soft-delete model; exact spellings/case-sensitivity and definitions are still
// pending informatics team confirmation.

CodeSystem: DocumentReferenceRemovalReasonCS
Id: documentreference-removal-reason-cs
Title: "DocumentReference Removal Reason CodeSystem"
Description: "The DocumentReference Removal Reason code system defines concepts to support the logical removal of My Health Record (MHR) resources, as recorded in an accompanying DocumentReference instance. Each code indicates why the artefact has been flagged as removed, each restricted to use by a particular acting system type (consumer or provider)."
* ^purpose = "To classify the reason a DocumentReference has been flagged as removed in the My Health Record (MHR) system."
* ^url = "http://digitalhealth.gov.au/fhir/cc/CodeSystem/documentreference-removal-reason-cs"
* ^status = #draft
* ^experimental = false
* ^caseSensitive = true
* ^content = #complete
* ^count = 3

* #Withdrawn "Withdrawn" "The authoring/uploading provider organisation has withdrawn the document, e.g. because it was created in error, has been superseded, or is no longer clinically relevant. May only be used by those systems acting on behalf of a provider."
* #ElectToRemove "Elect to Remove" "The consumer has elected to remove the document from their record, exercising their right to control visibility of their own health information. May only be used by those systems acting on behalf of a consumer."
* #IncorrectIdentity "Incorrect Identity" "The document was associated with the wrong patient identity (misidentification/mismatched record), which either party may detect and flag. May be used by those systems acting on behalf of a consumer or a provider."
