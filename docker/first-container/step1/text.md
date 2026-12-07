# Task 1: Deploy an Nginx Container

## Step 1: Check Docker version

Execute:

`docker --version`{{exec}}

## Step 2: Download Nginx image

Execute:

`docker pull nginx:alpine`{{exec}}

## Step 3: Deploy Nginx

Execute:

`docker run -d --name my-nginx -p 8080:80 nginx:alpine`{{exec}}

## Step 4: Verify container

Execute:

`docker ps`{{exec}}

You should see a container named:

`my-nginx`

## Step 5: Test Nginx

Execute:

`curl http://localhost:8080`{{exec}}

You should receive an HTML response.

## Validation

Click the CHECK button to validate your deployment.
