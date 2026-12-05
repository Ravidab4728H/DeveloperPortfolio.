# API Summary

REST API allows applications to communicate over HTTP.
It provides access to data in formats such as JSON.

## HTTP Status Codes
200: Request successful.
404: Resource not found.

## jq Filter
{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}

name: User's name.
repos: Number of public repositories.
followers: Number of followers.
joined: Account creation date.
