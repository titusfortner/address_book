# Address Book

A simple web app for showing off your testing

This application is deployed to: https://a.testaddressbook.com/

## Running locally

```
bin/setup
```

## Deployment

Deployed on Render's free plan from `render.yaml`. Production uses SQLite on Render's ephemeral disk,
so all data resets whenever the service restarts, including after it sleeps from 15 minutes of inactivity.
The first request after a sleep takes about a minute.
