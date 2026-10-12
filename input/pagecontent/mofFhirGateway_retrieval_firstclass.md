Retrieval of a specific first-class resource is performed using the document ID associated with that resource. The same retrieval pattern, described below, is applied to each supported resource type, with a dedicated page describing any resource-specific examples.

The high-level flow is shown in the following diagram.

```mermaid
flowchart LR
    Client
    Facade["MoF Façade"]
    Adapter["Adapter:<br/>Get Document"]
    MyHR["Existing MyHR via OSB"]
    NRS["MoF NRS"]
    
    Client -->|"1 - B2B FHIR Client<br/>GET /{resource}?<br/>identifier=document ID"| Facade
    Facade -->|2 - Forward request to<br/>Get Document Camel route| Adapter
    Adapter -->|3 - Functional_Authorise| MyHR
    Adapter -->|4 - GET document<br/>identifier=Document ID| NRS
    Adapter -->|5 - Convert from CDA<br/>to FHIR if required| Adapter
    Adapter -->|6 - Return FHIR resource<br/>to caller| Facade
```

> Note the document identifier `<system>` is a placeholder and the real implementation will use the value documented in the Agency's Implementation Guide.

#### Error Response

If an error is encountered during processing, an OperationOutcome response is returned to the caller.

---
### Authorisation tokens
The incoming request needs to provide sufficient information to allow authorisation of the caller, as described in the Agency's Authorisation Approach guidance.

---
### Functional Authorise Requirements

The MHR Adapter calls out to the OSB-exposed functional authorise API, which:
- Performs the appropriate business rules to determine access
- Returns the document ID that the caller is permitted to see

The Adapter passes the following data to the functional authorise API:
- Patient's IHI
- Calling organisation's HPI-O
- Calling practitioner's HPI-I if available
- Calling client type
- Document ID to verify access against

The Functional Authorise API returns the following data:
- Functional Authorisation outcome
- Requested [0..1] document ID

---

### Retrieving from the MoF NRS by Document ID

Given the content in the NRS could be a FHIR resource or a zipped CDA package, a consistent document retrieval approach is needed. As per the document upload specification, all content stored in the MoF — whether an uploaded CDA.zip file, native FHIR resource(s), or a combination of both — uses a DocumentReference to manage the linking of these disparate pieces of content.

Here's an example of retrieving a document from the NRS:

```code
GET /DocumentReference?patient:Patient.identifier=http://ns.electronichealth.net.au/id/hi/ihi/1.0|8003609900420068 
                      &identifier=http://digitalhealth.gov.au/fhir/identifier|DOC-SOAP-0001
                      &_include=DocumentReference:related
```
#### Response

In the following example a CDA.zip file has been stored as an external binary attachment in addition to having a pre-converted FHIR MedicationRequest. The MedicationRequest object is returned as an `include` search mode in the Bundle `searchset`.

```json
{
  "resourceType": "Bundle",
  "id": "4a38e6e3-9e33-4c88-86cd-7da17dad8d7f",
  "type": "searchset",
  "entry": [
    {
      "fullUrl": "http://localhost:8000/DocumentReference/531052",
      "resource": {
        "resourceType": "DocumentReference",
        "id": "531052",
        "masterIdentifier": {
          "system": "urn:ietf:rfc:3986",
          "value": "urn:oid:1.2.36.1.2001.1006.1.999999.1"
        },
        "identifier": [
          {
            "system": "https://example.org/mof/document-id",
            "value": "DOC-SOAP-0001"
          }
        ],
        <___snip___>
        "content": [
          {
            "attachment": {
              "contentType": "application/zip",
              "_data": {
                "extension": [
                  {
                    "url": "http://hapifhir.io/fhir/StructureDefinition/externalized-binary-id",
                    "valueString": "GJoD87QPG9mmSTX0vENaCwvPOpSLdwdy62dBjjZAkZWePcHrzAFw6cfBebPyxJHkY2f439R0PAB7PsAuepZnapa1k2IzxQK9cYP5"
                  },
                  {
                    "url": "http://hapifhir.io/fhir/StructureDefinition/externalized-binary-hash-sha256",
                    "valueString": "9eceecb4db807c6e2dfbd02fc9b906ab2f6c8f0a2c25628d9b3f5344d96ef98e"
                  }
                ]
              },
              "size": 7980,
              "title": "Original CDA prescription archive"
            }
          }
        ],
        "context": {
          "related": [
            {
              "reference": "MedicationRequest/531051"
            }
          ]
        }
      },
      "search": {
        "mode": "match"
      }
    },
    {
      "fullUrl": "http://localhost:8000/MedicationRequest/531051",
      "resource": {
        "resourceType": "MedicationRequest",
        "id": "531051",
        "identifier": [
          {
            "system": "https://example.org/mof/medication-request-id",
            "value": "DOC-SOAP-0001"
          }
        ],
        <___snip___>
      },
      "search": {
        "mode": "include"
      }
    }
  ]
}
```
In scenarios where content has been migrated from MHR to MoF and has not been pre-converted to FHIR, only the DocumentReference is returned.

---
### Processing the response

If the response contains an included FHIR resource in the Bundle `searchset`, that resource is returned to the client as a `match` search mode entry in the response Bundle.

If there is no included FHIR resource, an additional request is made to retrieve the binary CDA.zip file:

```code
GET /DocumentReference/531052/$binary-access-read?path=DocumentReference.content.attachment
```

This returns the native binary resource (i.e. it is NOT base64 encoded). The Adapter extracts the CDA_ROOT.XML file from the zip, transforms it to FHIR, and returns it to the caller.

## Sequence Diagram
```mermaid
sequenceDiagram
    autonumber
    participant Client as FHIR Client
    participant GW as API Gateway
    participant Facade as MoF Façade
    participant Adapter as Adapter: Get Document
    participant OSB as Existing MyHR (OSB)
    participant OES as OES/OID
    participant RLS as RLS
    participant NRS as MoF NRS

    Client->>GW: GET /{resource}?patient.identifier=<IHI>&identifier=DocumentID
    GW->>Facade: Forward (token validated at gateway)
    Facade->>Adapter: Forward to Get Document Camel route

    Adapter->>OSB: OSB_Functional_Authorise (IHI, DocumentID)
    OSB->>OES: Functional Authorisation
    Note right of OES: 1. IHI is present and active<br/>2. Org has read access<br/>3. Document type authorised
    OES-->>OSB: Authorisation "approved"
    OSB->>RLS: Verify DocumentID is in the allowed list for patient IHI
    RLS-->>OSB: DocumentID confirmed — patient details (IHI, name, gender, birthDate)
    OSB-->>Adapter: Approval + patient details (IHI, name, gender, birthDate)

    Adapter->>NRS: GET /DocumentReference?patient:Patient.identifier=<system>|<IHI>><br/>&identifier=<system>|<DocumentID>&_include=DocumentReference:related
    NRS-->>Adapter: DocumentReference (potentially with FHIR resource as an include)
    alt A FHIR resource is not returned along with the DocumentReference. Retrieve the CDA.zip and convert to FHIR on-the-fly
      Adapter->>NRS: GET /DocumentReference/<resource.id>/$binary-access-read?path=DocumentReference.content.attachment
      NRS-->>Adapter: Return the CDA.zip as a binary stream 
      Adapter->>Adapter: Convert the CDA content to FHIR
    end
    Adapter-->>Facade: Resource (FHIR R4)
    Facade-->>GW: Resource (FHIR R4)
    GW-->>Client: 200 OK — Resource (FHIR R4)
```

### Supported resources

1. MedicationRequest - refer to [MoF FHIR Gateway - Get MedicationRequest](mofFhirGateway_retrieval_firstclass_medicationrequest.html)
2. MedicationDispense - refer to [MoF FHIR Gateway - Get MedicationDispense](mofFhirGateway_retrieval_firstclass_medicationdispense.html)

<script type="text/javascript">
(function() {
  // the template renders mermaid diagrams in sandboxed iframes with no natural height, forcing a scrollbar; re-render inline instead
  var mermaidSources = [];
  document.addEventListener('DOMContentLoaded', function() {
    document.querySelectorAll('pre.language-mermaid code.language-mermaid').forEach(function(code) {
      mermaidSources.push(code.textContent);
    });
  });
  window.addEventListener('load', function() {
    if (!window.mermaid) { return; }
    document.querySelectorAll('div.mermaid').forEach(function(div, i) {
      div.removeAttribute('data-processed');
      div.textContent = mermaidSources[i] || div.textContent;
    });
    mermaid.initialize({ securityLevel: 'loose' });
    mermaid.run();
  });
})();
</script>
