| Header          | Cardinality | Requirement | Fixed Value(s)              | Supported Value(s)                        | Notes                                                             |
| --------------- | ----------- | ----------- | --------------------------- | ----------------------------------------- | ----------------------------------------------------------------- |
| `Accept`        | 0..1        | SHALL       | -                           | `application/fhir+json`                   | Clients SHALL indicate that JSON responses are accepted.          |
| `Content-Type`  | 0..1        | SHALL\*     | `application/fhir+json`     | -                                         | Required whenever the request contains a body.                    |
| `Authorization` | 1..1        | SHALL       | `Bearer <access-token>`     | -                                         | OAuth 2.0 bearer token used for authentication and authorization. |
| `Prefer`        | 0..1        | MAY         | -                           | `return=minimal`, `return=representation` | Used to request preferred response behaviour.                     |
| `If-None-Exist` | 0..1        | MAY         | -                           | Search criteria                           | Supported for conditional create operations.                      |
| `If-Match`      | 0..1        | MAY         | Resource version identifier | -                                         | Supported for version-aware update operations.                    |
