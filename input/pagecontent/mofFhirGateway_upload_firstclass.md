### Overview

#### Sequence diagram

```mermaid
sequenceDiagram
  autonumber
  participant Client as FHIR Client
  participant Facade as MoF Façade
  participant Profile as Profile Repository
  participant Onto as Terminology Server
  participant Adapter as MoF Adapter
  participant NRS as MoF NRS

  Client->>Facade: POST /<<resource>> (FHIR R4)
  Facade->>Profile: Validate incoming FHIR instance
  Profile->>Onto: Validate terminology codes
  Onto-->>Profile: Terminology validation result
  Profile-->>Facade: Validation passed

  Facade->>Adapter: Forward request to the adapter

  Adapter->>Adapter: Create transaction Bundle
  Adapter->>NRS: Persist the FHIR transaction bundle
  NRS-->>Adapter: Committed — resource IDs assigned

  Adapter-->>Facade: Success (created resource references)
  Facade-->>Client: 201 Created
```

##### Overview of steps

1. The FHIR Client sends a `POST` request to the MoF Façade endpoint associated with the specific resource, e.g., a `MedicationRequest` resource to the `/MedicationRequest` endpoint.
2. The MoF Façade validates the incoming FHIR instance against the relevant profile using the Profile Repository
3. The Profile Repository validates any terminology codes with the Terminology Server
4. The Terminology Server returns the validation result to the Profile Repository.
5. The Profile Repository returns the validation result to the MoF Façade. Alternate flow: If validation fails, an error response is returned to the FHIR Client.
6. Upon successful validation, the MoF Façade forwards the request to the MoF Adapter, for internal processing
7. The MoF Adapter creates a FHIR transaction Bundle containing the specific submitted resource and other related resources, such as DocumentReference, Provenance.
8. The MoF Adapter sends the transaction Bundle to the MoF NRS for persistence.
9. The MoF NRS commits the transaction and returns the assigned resource IDs to the MoF Adapter.
10. The MoF Adapter returns a success response with the created resource references to the MoF Façade.
11. The MoF Façade responds to the FHIR Client with a `201 Created` status.

#### Inputs

The uploading client SHALL include the necessary HTTP headers and provide a valid instance of the specific resource being uploaded in the request body.

### HTTP Headers

TBD - probably refer out to a common HTTP headers documentation section

### Body HTTP

The request body SHALL contain a valid instance of the specific resource being uploaded.

#### Processing

#### Outputs

#### Example

##### Success

##### Failure
