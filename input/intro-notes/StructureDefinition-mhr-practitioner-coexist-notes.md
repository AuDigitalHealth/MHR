{% include table-styles.md %}

#### Mapping of Practitioner.name to XCN datatype

The FHIR `Practitioner.name` element is mapped to the HL7 V2 XCN (Extended Composite ID Number and Name for Persons) datatype as follows:

<div class="mhr-styled-table" markdown="1">

| Practitioner name element | XCN component | Notes |
| --- | --- | --- |
| `Practitioner.name.family` | `XCN.2` (Family Name) | |
| `Practitioner.name.given[0]` | `XCN.3` (Given Name) | The first instance of the FHIR `Practitioner.name.given` array |
| `Practitioner.name.given[1..n]` | `XCN.4` (Second/Further Given Names) | The second and subsequent instances of the FHIR `Practitioner.name.given` array |
| `Practitioner.name.prefix` | `XCN.6` (Prefix) | |

</div>
