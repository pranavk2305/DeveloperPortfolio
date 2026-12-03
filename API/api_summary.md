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

Retrieved public GitHub profile information and saved it in github_profile.json.

### JSONPlaceholder API
Endpoint: https://jsonplaceholder.typicode.com/posts

Retrieved 100 sample posts and saved them in sample_posts.json.

## 4. Using jq

The jq command was used to filter JSON data.

Example:

`jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'`

This extracts the name, public repository count, followers, and account creation date.

The command `jq length` counts the number of records in the JSON array.
