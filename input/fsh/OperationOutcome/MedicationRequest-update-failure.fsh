Instance: medicationrequest-update-failure
InstanceOf: OperationOutcome
Usage: #example
Description: """
Sample supersede (conditional update) failure for a MedicationRequest resource, where the identifier
search parameter does not resolve to exactly one existing resource, or the submitted Information
Instance Identifier has not changed from the resource being superseded.
"""

* issue.severity = #error
* issue.code = #conflict
* issue.diagnostics = "Unable to supersede MedicationRequest: no resource matched identifier \"http://ns.electronichealth.net.au/id/information-instance-identifier|2.25.302836700598455765556474351659180321001\", or the submitted Information Instance Identifier has not changed from the resource being superseded."
