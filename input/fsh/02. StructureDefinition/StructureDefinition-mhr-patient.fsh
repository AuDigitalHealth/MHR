Profile: MhrPatient
Parent: AUCorePatient
Id: mhr-patient
Title: "MHR Patient"
Description: "This profile constrains the [AU Core Patient profile](http://hl7.org.au/fhir/core/StructureDefinition/au-core-patient) for use in the My Health Record system. An instance of this profile is required to invoke any of the My Health Record named queries or when uploading data to a consumer's record on MHR."

* . ^short = "MHR Patient"

* identifier[ihi] 1..1

* extension contains
    $person-age-ext named personAge 0..1 and
    $source-of-death-notification-ext named sourceOfDeathNotification 0..1

* extension[personAge] MS
* extension[sourceOfDeathNotification] MS
* extension[indigenousStatus] MS
* extension[closingTheGapRegistration] MS
* extension[mothersMaidenName] MS

* birthDate.extension contains
    $dob-calc-from-age-ext named dobCalculatedFromAge 0..1 and
    $date-accuracy-indicator-ext named dateAccuracyIndicator 0..1

* birthDate.extension[dobCalculatedFromAge] MS
* birthDate.extension[dateAccuracyIndicator] MS

* deceased[x].extension contains
    $date-accuracy-indicator-ext named dateAccuracyIndicator 0..1
* deceased[x].extension[dateAccuracyIndicator] MS
