Profile: ContentByPatientInParams
Parent: MhrBaseInParameters
Id: content-by-patient-in-params
Title: "ContentByPatientInParams"
Description: "Parameters for the MHR Content by Patient named query."

* . ^short = "MHR Content by Patient In Parameters"
* parameter contains 
    code 0..* and 
    date 0..1 and
    include-content 0..1
* parameter[code].name = #code
* parameter[code].value[x] only string
* parameter[code].resource 0..0

* parameter[date].name = #date
* parameter[date].value[x] only string
* parameter[date].resource 0..0

* parameter[include-content].name = #include-content
* parameter[include-content].value[x] only string
* parameter[include-content].resource 0..0
