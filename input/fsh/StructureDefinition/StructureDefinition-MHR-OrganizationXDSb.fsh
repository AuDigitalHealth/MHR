Profile: MHR_OrganizationXDSb
Parent: $AUCoreOrganization
Id: mhr-organization-xdsb
Title: "MHR Organization XDSb"
Description: "The Organization profile defines the structure and constraints for organizations in the My Health Record (MHR) system specifically to satisfy XDS.b requirements."
* ^purpose = "To represent organizations in the My Health Record (MHR) system to fulfill XDS.b requirements"
* ^status = #draft
* ^experimental = true

* type 1..1
* type from MHR_Healthcare_Facility_TypeCode_VS (required)
