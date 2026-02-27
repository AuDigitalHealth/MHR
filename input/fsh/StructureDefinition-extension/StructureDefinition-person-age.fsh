Extension: PersonAge
Id: person-age-1
Title: "Person Age"
Description: "This extension represents a person's age as a quantity with an accuracy indicator. It provides both the age value with appropriate units and a boolean flag indicating whether the age is accurate or estimated."
* ^url = "http://digitalhealth.gov.au/fhir/cc/StructureDefinition/person-age"

* ^context.type = #element
* ^context.expression = "Patient"

* . ^short = "Person age with accuracy indicator"
* . ^definition = "A complex extension to represent a person's age including both the quantified age and an indicator of its accuracy."

* extension contains
    quantity 1..1 MS and
    accuracyIndicator 0..1 MS

* extension[quantity] ^short = "Age quantity"
* extension[quantity] ^definition = "The person's age expressed as a quantity with appropriate time units."
* extension[quantity].url = "quantity" (exactly)
* extension[quantity].value[x] only Quantity
* extension[quantity].valueQuantity.value 1..1
* extension[quantity].valueQuantity.system 1..1
* extension[quantity].valueQuantity.system = $ucum (exactly)
* extension[quantity].valueQuantity.code 1..1
* extension[quantity].valueQuantity.code from $age-units (required)
* extension[quantity].valueQuantity ^short = "Age value with units"
* extension[quantity].valueQuantity ^definition = "The age value expressed in time units such as years, months, days, etc."

* extension[accuracyIndicator] ^short = "Age accuracy indicator"
* extension[accuracyIndicator] ^definition = "Boolean indicator of whether the provided age is accurate (true) or estimated/approximate (false)."
* extension[accuracyIndicator].url = "accuracyIndicator" (exactly)
* extension[accuracyIndicator].value[x] only boolean
* extension[accuracyIndicator].valueBoolean ^short = "True if age is accurate, false if estimated"
* extension[accuracyIndicator].valueBoolean ^definition = "Indicates whether the age value is known to be accurate (true) or is an estimate or approximation (false)."