Instance: MhrXDSbDocumentReferenceExample
InstanceOf: MhrXDSbDocumentReference
Usage: #example
Title: "MHR XDS.b Document Reference Example"
Description: "An example of a document reference from the MHR XDS.b system representing a discharge summary"

* masterIdentifier.system = "urn:ietf:rfc:3986"
* masterIdentifier.value = "urn:uuid:12345678-abcd-1234-abcd-1234567890ab"

* identifier[0].system = "urn:oid:1.2.3.4.5.6.7.8"
* identifier[0].value = "urn:uuid:entry-uuid-xyz"

* status = #current

* type.coding[0] = $loinc#59258-4 "Emergency department Discharge Summary"

* category[0].coding[0] = $loinc#18842-5 "Discharge Summary"

* subject.reference = "Patient/example-mhr-patient"

* date = "2023-12-01T08:30:00Z"

* author[0].reference = "Practitioner/example-mhr-practitioner"

* description = "Emergency department Discharge Summary"

* content[0].attachment.contentType = #application/pdf
* content[0].attachment.language = #en
* content[0].attachment.url = "https://repository.example.org/doc/abcd"
* content[0].attachment.size = 24576
* content[0].attachment.hash = "da39a3ee5e6b4b0d3255bfef95601890afd80709"
* content[0].attachment.creation = "2023-12-01T08:00:00Z"

* content[0].format.system = "urn:ietf:rfc:3986"
* content[0].format.code = #urn:ihe:...:2007
* content[0].format.display = "CDA R2 document"
