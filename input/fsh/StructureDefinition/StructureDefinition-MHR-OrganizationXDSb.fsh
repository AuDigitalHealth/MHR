Profile: MHR_OrganizationXDSb
Parent: $AUCoreOrganization
Id: mhr-organization-xdsb
Title: "MHR Organization XDSb"
Description: "The Organization profile defines the structure and constraints for organisations in the My Health Record (MHR) system specifically to support MHR indexing and retrieval mechanisms."
* ^purpose = "To represent organisations in the MHR system to support MHR indexing and retrieval mechanisms."
* ^status = #draft
* ^experimental = true

* type 1..1
* type from MHR_Healthcare_Facility_TypeCode_VS (required)


 via the 