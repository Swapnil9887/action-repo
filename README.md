# action-repo

This repository contains a GitHub Actions workflow that forwards GitHub event payloads (push and pull_request) to a configured webhook URL.

Setup

- Add a repository secret named `WEBHOOK_URL` with the full URL to the webhook endpoint (e.g. https://your-host/webhook).

Behavior

- On `push` and `pull_request` events the workflow posts the original event JSON to `WEBHOOK_URL` with `X-GitHub-Event` header set.
