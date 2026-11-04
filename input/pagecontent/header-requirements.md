### HTTP Headers

The following tables outline the MHR API Gateway server requirements with regards to HTTP headers

#### Request

| Header                | Conformance | Value(s)                                                               | Notes                                                                                                                                                                                           |
| --------------------- | ----------- | ---------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `Authorization`       | Required    | `Bearer <access-token>`                                                | OAuth 2.0 bearer token used for authentication and authorization. JWT access token issued by MoF IDAM. For full details, refer to the [OAuth Developer Guide](OAuth-Developer-Guide.html) page. |
| `Content-Type`        | Required    | `application/fhir+json`                                                | Only for `POST` and `PUT` requests. Request body media type. Only `application/fhir+json` is accepted.                                                                                          |
| `MHR-Client-User-Id`  | Required    | E.g. `user-12345`                                                      | User identifier for the client performing the request.                                                                                                                                          |
| `MHR-Client-Id-Type`  | Required    | E.g. `HPIO`                                                            | Type of the client user identifier.                                                                                                                                                             |
| `MHR-Client-Username` | Required    | E.g. `Dr. John Smith`                                                  | Username or display name of the client user.                                                                                                                                                    |
| `Accept`              | Optional    | `application/fhir+json`                                                | Defaults to `application/fhir+json` when absent.                                                                                                                                                |
| `X-Request-Id`        | Optional    | 1 to 36 characters, for example `d35f3b53-a31f-0e66-9ee4-2a91ec832ff9` | Client-generated correlation id, returned in the `X-Request-Id` response header. A longer value is rejected.                                                                                    |

Other headers submitted by the client may be overwritten by the API Gateway or ignored by the server.

#### Response

| Header         | Applies to            | Value(s)                                 | Notes                                                     |
| -------------- | --------------------- | ---------------------------------------- | --------------------------------------------------------- |
| `Content-Type` | All responses         | `application/fhir+json`                  |                                                           |
| `X-Request-Id` | All responses         | The client-supplied `X-Request-Id` value |                                                           |
| `Retry-After`  | `429` error responses | Integer number of seconds (minimum 0)    | The number of seconds to wait before retrying the request |

Other additional response headers will be propagated to the client as received from the server.
