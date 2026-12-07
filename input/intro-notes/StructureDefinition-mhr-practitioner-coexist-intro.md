{% include table-styles.md %}

### Usage notes

In the context of upload to the MHR as contained within a FHIR resource, Practitioner details herein **SHALL** match the submitted RESTful HTTP headers of the request for the author. Specifically:

<div class="mhr-styled-table" markdown="1">

| Header | Description | FHIR resource map |
|:----------|:------------|:------------|
| `MHR-Client-Username`| Username of the client user, as a string. For example "Dr. Frank Devine" | `Practitioner.name` |
| `MHR-Client-User-Id`| User ID of the client user, as a string. For example "8003618233389278" for a HPI-I | `Practitioner.identifier[HPII].value` |

</div>

Refer to the [HTTP header requirements](header-requirements.html) page for details.

### Mapping to XCN

Refer to the [notes section below](StructureDefinition-mhr-practitioner-coexist.html#mapping-of-practitionername-to-xcn-datatype) for details on how the FHIR `Practitioner.name` element maps to the HL7 V2 XCN datatype.
