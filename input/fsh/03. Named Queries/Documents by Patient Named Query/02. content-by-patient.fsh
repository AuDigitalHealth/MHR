Instance: mhr-content-by-patient
InstanceOf: OperationDefinition
Title: "MHR Content by Patient Query"
Usage: #definition
Description: "The Content by Patient Query allows for the retrieval of content associated with a specific patient."

* version = "0.1.0"
* status = #draft
* name = "MhrContentByPatient"
* kind = #query
* code = #content-by-patient
* resource = #List
* system = false
* type = true
* instance = false
* inputProfile = "http://digitalhealth.gov.au/fhir/mof/StructureDefinition/content-by-patient-in-params"
//* outputProfile = "http://digitalhealth.gov.au/fhir/mof/StructureDefinition/mhr-documents-by-patient-query-response"

* parameter[0].name = #ihi
* parameter[=].use = #in
* parameter[=].min = 1
* parameter[=].max = "1"
* parameter[=].documentation = "The IHI identifier of the patient the query is about."
* parameter[=].type = #string
* parameter[=].searchType = #token

* parameter[+].name = #medicare-card-number
* parameter[=].use = #in
* parameter[=].min = 0
* parameter[=].max = "1"
* parameter[=].documentation = "The Medicare card number of the patient the query is about."
* parameter[=].type = #string
* parameter[=].searchType = #token

* parameter[+].name = #patient.birthdate
* parameter[=].use = #in
* parameter[=].min = 0
* parameter[=].max = "1"
* parameter[=].documentation = "The date of birth of the patient."
* parameter[=].type = #string
* parameter[=].searchType = #date

* parameter[+].name = #patient.given
* parameter[=].use = #in
* parameter[=].min = 0
* parameter[=].max = "*"
* parameter[=].documentation = "The given names of the patient."
* parameter[=].type = #string
* parameter[=].searchType = #string

* parameter[+].name = #patient.family
* parameter[=].use = #in
* parameter[=].min = 0
* parameter[=].max = "1"
* parameter[=].documentation = "The family name of the patient."
* parameter[=].type = #string
* parameter[=].searchType = #string

* parameter[+].name = #patient.gender
* parameter[=].use = #in
* parameter[=].min = 0
* parameter[=].max = "1"
* parameter[=].documentation = "The gender of the patient."
* parameter[=].type = #string
* parameter[=].searchType = #token

* parameter[+].name = #code
* parameter[=].use = #in
* parameter[=].min = 0
* parameter[=].max = "*"
* parameter[=].documentation = "The content type. All content types are returned if not specified."
* parameter[=].type = #string
* parameter[=].searchType = #token
* parameter[=].binding.strength = #required
* parameter[=].binding.valueSet = "https://healthterminologies.gov.au/fhir/ValueSet/mhr-record-type-1"

* parameter[+].name = #date
* parameter[=].use = #in
* parameter[=].min = 0
* parameter[=].max = "1"
* parameter[=].documentation = "The date range of the data to be retrieved based on creation date"
* parameter[=].type = #string
* parameter[=].searchType = #date

* parameter[+].name = #include-content
* parameter[=].use = #in
* parameter[=].min = 0
* parameter[=].max = "1"
* parameter[=].documentation = "If true, the health data content is included in the response. If false or not provided, only the metadata is included."
* parameter[=].type = #string
* parameter[=].searchType = #token


* parameter[+].name = #return
* parameter[=].use = #out
* parameter[=].min = 1
* parameter[=].max = "1"
* parameter[=].documentation = "The bundle type is `searchset` containing health information packages meeting the criteria. This Bundle is an instance of the [http://digitalhealth.gov.au/fhir/mof/StructureDefinition/mhr-content-by-patient-query-response](StructureDefinition-mhr-content-by-patient-query-response.html) profile."
* parameter[=].type = #Bundle