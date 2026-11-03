// MHR Set Identifier
// Reusable Identifier profile fixing the system used to identify the lineage
// (set of revisions) a document instance belongs to.

Profile: MHR_SetIdentifier
Parent: Identifier
Id: mhr-setidentifier
Title: "MHR Set Identifier"
Description: "This identifier profile defines a unique business identifier for a set of related FHIR resources. It remains common across the same logical set or revision lineage, such as different representations or versions of the same clinical information." 

* ^status = #draft
* ^experimental = false

* system 1..1 MS
* system = $MHRSetIdentifierSystem (exactly)
* value 1..1 MS
