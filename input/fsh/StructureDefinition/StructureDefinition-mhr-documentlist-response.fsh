Profile:        FindDocumentReferencesResponse
Parent:         Bundle
Id:             FindDocumentReferencesResponseMessage
Title:          "MHR Find Document References Response message"
Description:    "A profile on the Find Document References Response message returned by the MHR System in response to a Find Document References request. The response is a Bundle of type searchset containing DocumentReference resources that match the search parameters of the request, or an empty Bundle if no matches are found."

* type = #searchset (exactly)
* total 1..
* entry ^slicing.discriminator[0].type = #profile
* entry ^slicing.discriminator[0].path = "resource"
* entry ^slicing.rules = #open
* entry.fullUrl 1..
* entry contains DocumentReference 0..*
* entry[DocumentReference] ^short = "DocumentReference"
* entry[DocumentReference].resource 1..
* entry[DocumentReference].resource only MhrXDSbDocumentReference
