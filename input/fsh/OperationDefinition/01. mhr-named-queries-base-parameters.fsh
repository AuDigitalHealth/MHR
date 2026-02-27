Profile: MhrBaseInParameters
Parent: Parameters
Id: MhrBaseInParameters
Title: "MHR Base In Parameters"
Description: "Base profile for common in parameters across all MHR named queries."

* . ^short = "MHR Named Queries Base Parameters"


* parameter ^slicing.discriminator.type = #value
* parameter ^slicing.discriminator.path = "name"
* parameter ^slicing.rules = #open
* parameter ^slicing.description = "Common parameters for MHR named queries"
* parameter ^slicing.ordered = false

* parameter contains
    ihi 1..1 and
    medicare-card-number 0..1 and
    patient-birthdate 0..1 and
    patient-given 0..* and
    patient-family 0..1 and
    patient-gender 0..1

* parameter[ihi].name = #ihi
* parameter[ihi].value[x] only string
* parameter[ihi].resource 0..0

* parameter[medicare-card-number].name = #medicare-card-number
* parameter[medicare-card-number].value[x] only string
* parameter[medicare-card-number].resource 0..0

* parameter[patient-birthdate].name = #patient.birthdate
* parameter[patient-birthdate].value[x] only string
* parameter[patient-birthdate].resource 0..0

* parameter[patient-given].name = #patient.given
* parameter[patient-given].value[x] only string
* parameter[patient-given].resource 0..0

* parameter[patient-family].name = #patient.family
* parameter[patient-family].value[x] only string
* parameter[patient-family].resource 0..0

* parameter[patient-gender].name = #patient.gender
* parameter[patient-gender].value[x] only string
* parameter[patient-gender].resource 0..0
