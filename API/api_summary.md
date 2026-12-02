# REST API Summary

## What is a REST API?
A REST API is a web interface that enables applications to communicate over HTTP methods such as GET and POST. It accesses resources via URLs and returns structured data in JSON format.

## HTTP Status Codes
* *200:* Request succeeded and returned the requested resource.
* *404:* Requested resource or endpoint was not found on the server.

## jq Filter Explanation
jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}' builds a new JSON object containing only the four specified fields extracted from the GitHub API response.
