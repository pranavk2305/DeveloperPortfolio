# API Interaction Summary

## 1. What is a REST API?

A REST API allows applications to communicate and exchange data over HTTP.
It uses methods such as GET to retrieve information from a server.

## 2. HTTP Status Codes

- 200 OK: The request was successful and data was returned.
- 404 Not Found: The requested resource could not be found.

## 3. APIs Used

### GitHub REST API

Endpoint: https://api.github.com/users/pranavk2305

Retrieved public GitHub profile information, including name, username, public repositories, and followers.

### JSONPlaceholder API

Endpoint: https://jsonplaceholder.typicode.com/posts

Retrieved 100 sample posts, including post titles and other details.

## 4. Python API Interaction

The `api_interaction.py` script uses the Python `requests` library to make live HTTP GET requests to both APIs.

It uses:
- `requests.get()` to send API requests.
- `raise_for_status()` to check for HTTP errors.
- `.json()` to convert responses into Python data.
- `.get()` to safely retrieve dictionary values.
- Exception handling to report request failures.

## 5. Saved JSON Responses

The following files contain previously downloaded API responses:

- `github_profile.json`
- `sample_posts.json`

## 6. Using jq

The jq command was used to filter JSON data.

Example:

`jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}' github_profile.json`

This extracts the name, public repository count, followers, and account creation date.
### Counting JSON Records

The command `jq length API/sample_posts.json` counts the number of records in the JSON array.

Output: `100`
