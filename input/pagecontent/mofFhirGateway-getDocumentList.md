### Overview

TBD

### Actors

TBD

### Preconditions

- the client will already have authenticated and have a valid access token that can be used to access MHR
- the Requesting client/organisation ID in bearer token

### Postconditions

TBD

### Overall process

- API endpoint is called
- request is passed to adaptor that orchestrates the request and returns a response
- response is returned to the client

### Step-by-step implementation

### 1) API endpoint is called

Refer to the [FHIR R4 specification](https://www.hl7.org/fhir/documentreference.html#search) for a comprehensive list of standard search parameters applicable to DocumentReference resources. Commonly used parameters for SHIP discovery include:

- **type**: Search by SHIP document type using LOINC or SNOMED-CT codes
- **date**: Search by SHIP creation or modification date using date ranges
- **patient**: Search by patient's IHI identifier number
- **status**: Search by SHIP publication status and exclude entered-in-error SHIPs

**Individual Parameter Examples:**

**Search by document type (type):**

The following example searches for SHIPs of specific types using LOINC and SNOMED-CT codes:

- LOINC code 34133-9 (Summary of episode note) and 18842-5 (Discharge summary)
- SNOMED-CT code 371535009 (Radiology report)

```HTTP
GET [base]/DocumentReference?type=http://loinc.org|34133-9
GET [base]/DocumentReference?type=http://loinc.org|18842-5
GET [base]/DocumentReference?type=http://snomed.info/sct|371535009
```

**Search by date range (date):**

The following example searches for SHIPs created or modified within specific date ranges:

- On or after January 1, 2024
- On or before December 31, 2024
- Between January 1, 2024 and December 31, 2024

```HTTP
GET [base]/DocumentReference?date=ge2024-01-01
GET [base]/DocumentReference?date=le2024-12-31
GET [base]/DocumentReference?date=ge2024-01-01&date=le2024-12-31
```

**Search by patient IHI:**

The following example searches for SHIPs associated with a specific patient using their IHI identifier:

- Patient with IHI 8003608333647261

```HTTP
GET [base]/DocumentReference?patient:identifier=http://ns.electronichealth.net.au/id/hi/ihi/1.0|8003608333647261
```

**Search by status (status):**

The following example searches for SHIPs based on their publication status, including current, superseded, and excluding entered-in-error SHIPs:

- Current SHIPs
- Superseded SHIPs
- SHIPs that are not entered-in-error

```HTTP
GET [base]/DocumentReference?status=current
GET [base]/DocumentReference?status=superseded
GET [base]/DocumentReference?status:not=entered-in-error
```

**Combined Parameter Examples:**

**Patient-specific SHIP discovery:**

```HTTP
GET [base]/DocumentReference?subject:identifier=http://ns.electronichealth.net.au/id/hi/ihi/1.0|8003608000228437&status=current&date=ge2024-01-01
```

**Document type and date range:**

```HTTP
GET [base]/DocumentReference?type=http://loinc.org|34133-9&date=ge2024-01-01&date=le2024-03-31&status=current
```

**Multiple document types for a patient:**

```HTTP
GET [base]/DocumentReference?subject:identifier=http://ns.electronichealth.net.au/id/hi/ihi/1.0|8003608000228437&type=http://loinc.org|34133-9,http://loinc.org|18842-5&status=current
```

**Recent SHIPs excluding errors:**

```HTTP
GET [base]/DocumentReference?date=ge2024-01-01&status:not=entered-in-error&_sort=-date&_count=50
```

### 2) Request is passed to adaptor that orchestrates the request and returns a response

TBD - detail?

### 3) Response is returned to the client

#### Success response

Bundle of type searchset containing DocumentReference resources matching the search criteria, with HTTP status code 200 OK.

#### Error response

– For general failures that would result in a HTTP 400 error response, the response will be an OperationOutcome resource indicating one or more errors that were encountered during processing
– Other error scenarios ...
