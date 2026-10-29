// MHR Set Identifier
// Reusable Identifier profile fixing the system used to identify the lineage
// (set of revisions) a document instance belongs to.

Profile: MHR_SetIdentifier
Parent: Identifier
Id: mhr-setidentifier
Title: "MHR Set Identifier"
Description: "Identifier that remains common across an entire lineage, family, or chain of document revisions in the MHR system."
* ^status = #draft
* ^experimental = false

* system 1..1 MS
* system = $MHRSetIdentifierSystem (exactly)
* value 1..1 MS
