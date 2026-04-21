
Instance: DocumentReference-Creation
InstanceOf: SearchParameter
Title: "Search on the DocumentReference.content.attachment.creation element"
Description: "Search Parameter extension enabling clients to search on the DocumentReference.content.attachment.creation element"
Usage: #definition
* description = "This SearchParameter enables finding DocumentReference by the creation dateTime and is modelled on the [IHE MHD search on the DocumentReference.content.attachment.creation element](https://profiles.ihe.net/ITI/MHD/SearchParameter/DocumentReference-Creation) SearchParameter."
* name = "DocumentReference_Creation"
* derivedFrom = "https://profiles.ihe.net/ITI/MHD/SearchParameter/DocumentReference-Creation"
* status = #active
* purpose = "This SearchParameter has been included as the [R4 DocumentReference specification](https://hl7.org/fhir/R4/documentreference.html#search) does not include this search parameter, by default. The [R5 DocumentReference specification](https://hl7.org/fhir/R5/documentreference.html#search) however does include it by default. It is therefore required to support the R4 MHR GetDocumentList transaction which requires searching on this element."
* code = #creation
* base = #DocumentReference
* expression = "DocumentReference.content.attachment.creation"
* type = #date
