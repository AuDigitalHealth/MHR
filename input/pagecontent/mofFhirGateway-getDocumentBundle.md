### Overview

TBD

### Actors

TBD

### Preconditions

TBD

### Postconditions

TBD

### Overall process

TBD

### Step-by-step implementation

TBD

Content fromn Scott Ferris's document Options paper MoF GetDocument API – Document (“payload”) return types


GetDocument API, which will enable CIS to retrieve clinical documents, such Discharge Summaries or Pathology Reports, that were previously submitted to MHR.

The GetDocument API responses will return documents inside a Shared Health Information Package (SHIP)—a generic, FHIR-based response structure. It is critical to note that, while SHIP uses FHIR to define the outer structure of the API response, the SHIP specification does not define or mandate the structure of the payload that the SHIP contains. In this way, SHIP is best thought of as a “content-agnostic container” (or "wrapper") for its response payload. In the case of MoF’s GetDocument API, the payload is the clinical document. And, while the clinical document will originally have been submitted to MHR as a CDA document, the MoF solution will transform CDA document to FHIR format and return that transformed document as the SHIP payload. 

