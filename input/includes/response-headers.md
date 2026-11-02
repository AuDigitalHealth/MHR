| Header         | Applies to            | Value(s)                                 | Notes                                                     |
| -------------- | --------------------- | ---------------------------------------- | --------------------------------------------------------- |
| `Content-Type` | All responses         | `application/fhir+json`                  |                                                           |
| `X-Request-Id` | All responses         | The client-supplied `X-Request-Id` value |                                                           |
| `Retry-After`  | `429` error responses | Integer number of seconds (minimum 0)    | The number of seconds to wait before retrying the request |

Other additional response headers will be propagated to the client as received from the server.
