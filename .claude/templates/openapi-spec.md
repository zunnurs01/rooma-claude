# Template: OpenAPI Spec Scaffold

Use this as the base for any new API spec. Replace all `[PLACEHOLDER]` values.
Referenced by `api-designer` agent and `/api-design` command.

---

```yaml
openapi: "3.1.0"

info:
  title: "[Resource] API"
  version: "1.0.0"
  description: |
    [One paragraph: what this API does and who it is for.]
  contact:
    name: "[Team Name]"
    email: "[team@example.com]"

servers:
  - url: "https://api.example.com/v1"
    description: Production
  - url: "https://api.staging.example.com/v1"
    description: Staging

tags:
  - name: "[Resource]"
    description: "[One sentence describing this resource group.]"

# ─────────────────────────────────────────────
# PATHS
# ─────────────────────────────────────────────

paths:

  /[resources]:

    get:
      operationId: list[Resources]
      summary: List [resources]
      description: Returns a paginated list of [resources].
      tags: ["[Resource]"]
      security:
        - bearerAuth: ["[resource]:read"]
      parameters:
        - $ref: '#/components/parameters/Page'
        - $ref: '#/components/parameters/PageSize'
        # Add resource-specific filters here:
        # - name: status
        #   in: query
        #   schema:
        #     type: string
        #     enum: [active, inactive]
      responses:
        "200":
          description: Paginated list of [resources].
          content:
            application/json:
              schema:
                $ref: '#/components/schemas/[Resource]List'
        "401": { $ref: '#/components/responses/Unauthorized' }
        "403": { $ref: '#/components/responses/Forbidden' }
        "429": { $ref: '#/components/responses/RateLimited' }

    post:
      operationId: create[Resource]
      summary: Create a [resource]
      description: Creates a new [resource] and returns the created record.
      tags: ["[Resource]"]
      security:
        - bearerAuth: ["[resource]:write"]
      requestBody:
        required: true
        content:
          application/json:
            schema:
              $ref: '#/components/schemas/[Resource]Create'
      responses:
        "201":
          description: "[Resource] created successfully."
          headers:
            Location:
              description: URL of the created [resource].
              schema:
                type: string
                format: uri
          content:
            application/json:
              schema:
                $ref: '#/components/schemas/[Resource]'
        "400": { $ref: '#/components/responses/BadRequest' }
        "401": { $ref: '#/components/responses/Unauthorized' }
        "403": { $ref: '#/components/responses/Forbidden' }
        "422": { $ref: '#/components/responses/UnprocessableEntity' }
        "429": { $ref: '#/components/responses/RateLimited' }

  /[resources]/{id}:

    parameters:
      - name: id
        in: path
        required: true
        description: Unique identifier of the [resource].
        schema:
          type: string
          format: uuid

    get:
      operationId: get[Resource]
      summary: Get a [resource]
      description: Returns a single [resource] by ID.
      tags: ["[Resource]"]
      security:
        - bearerAuth: ["[resource]:read"]
      responses:
        "200":
          description: "[Resource] found."
          content:
            application/json:
              schema:
                $ref: '#/components/schemas/[Resource]'
        "401": { $ref: '#/components/responses/Unauthorized' }
        "403": { $ref: '#/components/responses/Forbidden' }
        "404": { $ref: '#/components/responses/NotFound' }

    put:
      operationId: replace[Resource]
      summary: Replace a [resource]
      description: Fully replaces an existing [resource]. All fields must be provided.
      tags: ["[Resource]"]
      security:
        - bearerAuth: ["[resource]:write"]
      requestBody:
        required: true
        content:
          application/json:
            schema:
              $ref: '#/components/schemas/[Resource]Create'
      responses:
        "200":
          description: "[Resource] replaced."
          content:
            application/json:
              schema:
                $ref: '#/components/schemas/[Resource]'
        "400": { $ref: '#/components/responses/BadRequest' }
        "401": { $ref: '#/components/responses/Unauthorized' }
        "403": { $ref: '#/components/responses/Forbidden' }
        "404": { $ref: '#/components/responses/NotFound' }
        "422": { $ref: '#/components/responses/UnprocessableEntity' }

    patch:
      operationId: update[Resource]
      summary: Update a [resource]
      description: Partially updates an existing [resource]. Only provided fields are changed.
      tags: ["[Resource]"]
      security:
        - bearerAuth: ["[resource]:write"]
      requestBody:
        required: true
        content:
          application/json:
            schema:
              $ref: '#/components/schemas/[Resource]Update'
      responses:
        "200":
          description: "[Resource] updated."
          content:
            application/json:
              schema:
                $ref: '#/components/schemas/[Resource]'
        "400": { $ref: '#/components/responses/BadRequest' }
        "401": { $ref: '#/components/responses/Unauthorized' }
        "403": { $ref: '#/components/responses/Forbidden' }
        "404": { $ref: '#/components/responses/NotFound' }
        "422": { $ref: '#/components/responses/UnprocessableEntity' }

    delete:
      operationId: delete[Resource]
      summary: Delete a [resource]
      description: Permanently removes a [resource].
      tags: ["[Resource]"]
      security:
        - bearerAuth: ["[resource]:delete"]
      responses:
        "204":
          description: "[Resource] deleted. No content returned."
        "401": { $ref: '#/components/responses/Unauthorized' }
        "403": { $ref: '#/components/responses/Forbidden' }
        "404": { $ref: '#/components/responses/NotFound' }

# ─────────────────────────────────────────────
# COMPONENTS
# ─────────────────────────────────────────────

components:

  # ── Schemas ───────────────────────────────

  schemas:

    # Request body for POST and PUT
    [Resource]Create:
      type: object
      required:
        - [requiredField1]
        - [requiredField2]
      properties:
        [requiredField1]:
          type: string
          description: "[Description of this field.]"
          example: "[example value]"
        [requiredField2]:
          type: string
          description: "[Description of this field.]"
        [optionalField]:
          type: string
          description: "[Description. Defaults to X if omitted.]"

    # Request body for PATCH (all fields optional)
    [Resource]Update:
      type: object
      properties:
        [requiredField1]:
          type: string
          description: "[Description of this field.]"
        [optionalField]:
          type: string
          description: "[Description.]"

    # Full resource response (includes server-generated fields)
    [Resource]:
      type: object
      required:
        - id
        - [requiredField1]
        - [requiredField2]
        - createdAt
        - updatedAt
      properties:
        id:
          type: string
          format: uuid
          readOnly: true
          description: Unique identifier.
        [requiredField1]:
          type: string
          description: "[Description.]"
        [requiredField2]:
          type: string
          description: "[Description.]"
        [optionalField]:
          type: string
          description: "[Description.]"
        createdAt:
          type: string
          format: date-time
          readOnly: true
          description: ISO 8601 timestamp of creation.
        updatedAt:
          type: string
          format: date-time
          readOnly: true
          description: ISO 8601 timestamp of last update.

    # Paginated collection response
    [Resource]List:
      type: object
      required: [data, pagination]
      properties:
        data:
          type: array
          items:
            $ref: '#/components/schemas/[Resource]'
        pagination:
          type: object
          required: [total, page, pageSize, hasNext]
          properties:
            total:
              type: integer
              description: Total number of records matching the query.
            page:
              type: integer
              description: Current page number (1-based).
            pageSize:
              type: integer
              description: Number of records per page.
            hasNext:
              type: boolean
              description: Whether a next page exists.

    # Shared error shape — used by all 4xx and 5xx responses
    Error:
      type: object
      required: [code, message]
      properties:
        code:
          type: string
          description: Machine-readable error identifier.
          example: RESOURCE_NOT_FOUND
        message:
          type: string
          description: Human-readable explanation.
          example: "The requested resource was not found."
        details:
          type: array
          description: Field-level validation errors (optional).
          items:
            type: object
            required: [field, issue]
            properties:
              field:
                type: string
                example: email
              issue:
                type: string
                example: Must be a valid email address.

  # ── Shared Parameters ─────────────────────

  parameters:

    Page:
      name: page
      in: query
      description: Page number (1-based).
      schema:
        type: integer
        minimum: 1
        default: 1

    PageSize:
      name: pageSize
      in: query
      description: Number of results per page.
      schema:
        type: integer
        minimum: 1
        maximum: 100
        default: 20

  # ── Shared Responses ──────────────────────

  responses:

    BadRequest:
      description: Malformed request syntax or invalid field value.
      content:
        application/json:
          schema: { $ref: '#/components/schemas/Error' }
          example:
            code: BAD_REQUEST
            message: "Request body is not valid JSON."

    Unauthorized:
      description: Missing or invalid authentication credentials.
      content:
        application/json:
          schema: { $ref: '#/components/schemas/Error' }
          example:
            code: UNAUTHORIZED
            message: "A valid Bearer token is required."

    Forbidden:
      description: Authenticated but not authorized for this action.
      content:
        application/json:
          schema: { $ref: '#/components/schemas/Error' }
          example:
            code: FORBIDDEN
            message: "You do not have permission to perform this action."

    NotFound:
      description: Resource does not exist.
      content:
        application/json:
          schema: { $ref: '#/components/schemas/Error' }
          example:
            code: NOT_FOUND
            message: "The requested resource was not found."

    UnprocessableEntity:
      description: Request is well-formed but violates a business rule.
      content:
        application/json:
          schema: { $ref: '#/components/schemas/Error' }
          example:
            code: VALIDATION_ERROR
            message: "One or more fields are invalid."
            details:
              - field: email
                issue: Must be a valid email address.

    RateLimited:
      description: Rate limit exceeded.
      headers:
        Retry-After:
          description: Seconds until the rate limit resets.
          schema:
            type: integer
      content:
        application/json:
          schema: { $ref: '#/components/schemas/Error' }
          example:
            code: RATE_LIMIT_EXCEEDED
            message: "Too many requests. Retry after 60 seconds."

  # ── Security Schemes ──────────────────────

  securitySchemes:

    bearerAuth:
      type: http
      scheme: bearer
      bearerFormat: JWT
      description: OAuth 2.0 Bearer token. Obtain via Authorization Code + PKCE (user) or Client Credentials (service).

    # Uncomment if API key auth is also supported:
    # apiKey:
    #   type: apiKey
    #   in: header
    #   name: X-API-Key
    #   description: API Key for server-to-server integrations.

# Global security default — override per-operation as needed
security:
  - bearerAuth: []
```
