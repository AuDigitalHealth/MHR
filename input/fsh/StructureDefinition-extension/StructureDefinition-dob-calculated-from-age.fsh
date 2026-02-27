Extension: DHDobCalculatedFromAge
Id: dob-calculated-from-age-1
Title: "Date of Birth Calculated from Age"
Description: "This extension indicates whether a patient's date of birth was calculated or derived from their reported age rather than being directly provided. This is useful in situations where only age information is available and a birth date needs to be estimated."
* ^url = "http://digitalhealth.gov.au/fhir/cc/StructureDefinition/dob-calc-from-age"

* ^context.type = #element
* ^context.expression = "Patient.birthDate"

* . ^short = "Date of birth calculated from age indicator"
* . ^definition = "Boolean indicator of whether the patient's birthDate was calculated or derived from age information rather than being directly provided."

* value[x] only boolean
* valueBoolean ^short = "True if birthDate calculated from age"
* valueBoolean ^definition = "Indicates whether the birthDate value was calculated or estimated from age information (true) or was directly provided (false)."