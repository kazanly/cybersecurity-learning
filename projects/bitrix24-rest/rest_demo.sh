#!/bin/bash
# REST demo: GET (read) + POST (create), mirroring Bitrix24 crm.lead.list / crm.lead.add.
# Uses a free training API because Bitrix24 webhooks require a paid plan; the REST mechanics are identical.

echo "=== GET (read one record) - like crm.lead.list ==="
curl -s https://jsonplaceholder.typicode.com/posts/1 | python3 -m json.tool

echo
echo "=== POST (create a record) - like crm.lead.add ==="
curl -s -X POST https://jsonplaceholder.typicode.com/posts -H "Content-Type: application/json" -d '{"title":"New lead: Ivan","body":"phone 555-0100"}' | python3 -m json.tool

echo
echo "=== HTTP status code of POST (201 = Created) ==="
curl -s -o /dev/null -w "%{http_code}\n" -X POST https://jsonplaceholder.typicode.com/posts -H "Content-Type: application/json" -d '{"title":"x"}'
