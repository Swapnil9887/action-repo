# GitHub Webhook Setup Guide

This guide explains how to configure your GitHub repository to forward events to the webhook receiver.

## Prerequisites

- A webhook receiver running at a public URL (e.g., from Render, Heroku, or ngrok)
- Access to this repository's settings

## Step 1: Start the Webhook Receiver

If using **ngrok** (local testing):

```bash
cd /path/to/webhook-repo
docker compose up --build -d
# In another terminal:
ngrok http 5001
# Copy the public URL (e.g., https://abc123.ngrok.io)
```

If using **Render/Heroku** (production):
- Deploy webhook-repo first (see webhook-repo/DEPLOY.md)
- Your public URL will be `https://your-app-name.onrender.com` or `https://your-app-name.herokuapp.com`

## Step 2: Add Repository Secret

1. Go to **Settings → Secrets and variables → Actions** in your GitHub repository
2. Click **New repository secret**
3. Name: `WEBHOOK_URL`
4. Value: `https://your-public-url/webhook` (replace with your actual URL)
5. Click **Add secret**

Example URLs:
- ngrok: `https://abc123.ngrok.io/webhook`
- Render: `https://webhook-receiver.onrender.com/webhook`
- Heroku: `https://your-app.herokuapp.com/webhook`

## Step 3: Trigger the Workflow

The workflow (`notify.yml`) automatically runs on:
- **Push** events (any branch)
- **Pull request** events (any branch)

To test:
1. Make a commit and push to any branch:
   ```bash
   git add .
   git commit -m "Test webhook"
   git push origin main
   ```

2. Check the Actions tab in GitHub — you should see the workflow run

3. Check the webhook receiver UI (http://localhost:5001 or your public URL) — you should see the push event displayed

## Workflow Behavior

The workflow posts the original GitHub event JSON to your `WEBHOOK_URL` with the `X-GitHub-Event` header set.

Supported events:
- `push` → `PUSH` action
- `pull_request` → `PULL_REQUEST` or `MERGE` action (if merged)

## Troubleshooting

**Workflow fails with "WEBHOOK_URL secret not set"**
- Confirm the secret is added in Settings → Secrets and variables → Actions
- Check the secret name is exactly `WEBHOOK_URL`

**Webhook endpoint returns 404 or 500**
- Verify the URL is correct and publicly accessible
- Check the webhook receiver logs
- Test with: `curl -H "X-GitHub-Event: push" --data @test_payloads/push.json YOUR_URL/webhook`

**Events not showing in UI**
- Ensure the webhook receiver is running
- Check MongoDB connection (if using MongoDB backend)
- Test the `/events` endpoint: `curl YOUR_URL/events`
