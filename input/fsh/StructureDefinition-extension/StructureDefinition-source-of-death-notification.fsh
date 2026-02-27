Extension: SourceOfDeathNotification
Id: source-of-death-notification-1
Title: "Source of Death Notification"
Description: "This extension represents the source of death notification information for a patient. It indicates how the death was reported or documented."
* ^url = "http://digitalhealth.gov.au/fhir/cc/StructureDefinition/source-of-death-notification"

* ^context.type = #element
* ^context.expression = "Patient"

* . ^short = "Source of death notification"
* . ^definition = "The source or method by which the death notification was received or documented."

* value[x] only Coding
* valueCoding from $source-of-death-notification-1 (required)
* valueCoding ^short = "Source of death notification code"
* valueCoding ^definition = "A coded value indicating the source of the death notification, such as official death certificate, death register, or other documentation sources."