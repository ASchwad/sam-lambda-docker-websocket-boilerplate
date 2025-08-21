# Docker Container Lambda Deployment

This project now uses Docker containers for the `invoke` Lambda function while keeping `onConnect` and `onDisconnect` as standard zip deployments.

## Prerequisites

- AWS CLI configured
- SAM CLI installed
- Docker installed and running

## Deploy

```bash
# Build and deploy everything
sam build && sam deploy --guided

# Or for subsequent deploys
sam build && sam deploy
```

SAM will automatically:
1. Build the Docker image for the invoke function using the Dockerfile
2. Push the image to ECR
3. Deploy all functions (mixed zip + container)

## What Changed

- **invoke function**: Now uses Docker container (better for heavy Bedrock dependencies)
- **onConnect/onDisconnect**: Still use zip deployment (lightweight, faster cold starts)
- **No custom layers needed**: Dependencies included in container

## Local Testing

```bash
# Start local API
sam local start-api

# Test specific function
sam local invoke InvokeModelLambdaFunction -e events/invoke.json
```