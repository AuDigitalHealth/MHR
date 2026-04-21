Instance: FindDocumentReferencesResponseExample
InstanceOf: FindDocumentReferencesResponse
Usage: #example
Title: "MHR Find Document References Response Example"
Description: "An example response Bundle containing a single DocumentReference search result from the MHR system"

* type = #searchset
* id = "find-documentreferences-response-example"
* timestamp = "2023-12-01T09:00:00Z"
* total = 1

* link[0].relation = "self"
* link[0].url = "https://mhr-fhir-gateway.example.org/DocumentReference?patient=Patient/example-mhr-patient&status=current"

* entry[0].fullUrl = "https://mhr-fhir-gateway.example.org/DocumentReference/MhrXDSbDocumentReferenceExample"
* entry[0].resource = MhrXDSbDocumentReferenceExample
* entry[0].search.mode = #match