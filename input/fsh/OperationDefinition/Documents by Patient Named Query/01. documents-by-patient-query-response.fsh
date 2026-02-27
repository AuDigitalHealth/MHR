// Profile: MhrContentByPatientQueryResponse
// Parent: ShipQueryResponse
// Id: mhr-content-by-patient-query-response
// Title: "MHR Content by Patient Query Response"
// Description: """
// This profile defines the structure and expectations of a `searchset` that results from the MHR Content by Patient Query.
// """

// * entry[ship].resource only MhrDocument
// * entry[ship].search.mode = #match

// * entry contains 
//     fhirDocument 0..* MS and
//     documentReference 0..* MS and
//     binaryDocument 0..* MS

// * entry[fhirDocument] ^short = "A FHIR Document"
// * entry[fhirDocument].fullUrl 1..1 MS
// * entry[fhirDocument].resource 1..1 MS
// * entry[fhirDocument].resource only MhrFhirDocument
// * entry[fhirDocument].search.mode = #include

// * entry[documentReference] ^short = "A FHIR Document"
// * entry[documentReference].fullUrl 1..1 MS
// * entry[documentReference].resource 1..1 MS
// * entry[documentReference].resource only MhrDocumentReference
// * entry[documentReference].search.mode = #include

// * entry[binaryDocument] ^short = "A FHIR Document"
// * entry[binaryDocument].fullUrl 1..1 MS
// * entry[binaryDocument].resource 1..1 MS
// * entry[binaryDocument].resource only MhrBinaryDocument
// * entry[binaryDocument].search.mode = #include