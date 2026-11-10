// Shared invariants for MHR identifier profiles.

Invariant: mhr-oid-format
Description: "The identifier value SHALL be a valid Object Identifier (OID), expressed as a dotted-decimal numeric string (e.g. '2.25.12336700598455765556474351659180321001')."
Severity: #error
Expression: "matches('^[0-2](\\.(0|[1-9][0-9]*))+$')"
