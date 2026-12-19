# bitrix24-rest

Practicing REST API skills (the "Bitrix24 API" requirement from job ads). Bitrix24 REST
is accessed via an inbound webhook, which needs a paid plan, so the hands-on practice uses
a free training API (jsonplaceholder) with identical mechanics: HTTP methods, JSON body, status codes.

## Bitrix24 REST reference (how it works)
A webhook call:

    https://PORTAL.bitrix24.ru/rest/1/TOKEN/METHOD.json

- TOKEN: secret from the inbound webhook (like a password; grants scopes).
- METHOD: what to do, e.g. crm.lead.add (create lead), crm.lead.list (list leads),
  crm.deal.add (create deal), user.current (who am I).
- Parameters go as JSON; the response is JSON with a `result` field (e.g. the new lead id).

It is plain REST: method + params + JSON response, with a token in the URL.

## Hands-on demo (rest_demo.sh)
    bash rest_demo.sh

- GET  -> 200 OK, returns a record (like crm.lead.list).
- POST -> 201 Created, returns the new record with its id (like crm.lead.add).
- curl flags: -X (method), -H (header: Content-Type application/json), -d (JSON body).
