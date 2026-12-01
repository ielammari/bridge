# API

Everything sits under `/api/v1` and speaks JSON, except CV files, which are uploaded and downloaded as PDF. Signing in returns a token, in the response's `token` field, to send as `Authorization: Bearer <token>` with every other request:

```bash
curl -s http://localhost:8080/api/v1/auth/login \
  -H 'Content-Type: application/json' \
  -d '{"email": "rh@bridge.local", "password": "Bridge123!"}'
```

An error has this shape, a stable English `code` for programs and a French `message` for people:

```json
{ "code": "CV_REQUIRED", "message": "Ajoutez un CV à votre profil avant de postuler." }
```

The only errors without it come from the token check: a bare `401` for a missing or invalid token, and a bare `403` for a route the role cannot reach.

While the demo runs, <http://localhost:8080/swagger-ui.html> lists every endpoint with its parameters and responses, generated from the code, and its **Authorize** button takes the token so each request can be tried from the page. The clean production version does not serve it.
