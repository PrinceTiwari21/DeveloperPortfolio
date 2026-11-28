# API Interaction Summary

## What is a REST API?

A REST API allows different applications to communicate
with each other over HTTP. It allows clients to request
data from a server using standard HTTP methods.

## HTTP Status Codes

- 200 OK: The request was successful.
- 404 Not Found: The requested resource could not be found.

## jq Filter

The following jq filter was used to extract information
from the GitHub profile API response:

```jq
{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}
