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

### Remaining setup

The site is not live yet. The Heroku app and its old `a` CNAME at DreamHost have been deleted, so
`a.testaddressbook.com` currently has no DNS record.

1. In Render, sign in with GitHub, choose **New > Blueprint**, select this repo, and apply.
   `render.yaml` defines the service, free plan, and custom domain.
2. At DreamHost, add a CNAME for `a.testaddressbook.com` pointing to the target Render shows under the
   service's Custom Domains setting (something like `address-book.onrender.com`).
3. Wait for Render to verify the domain and issue the certificate, then delete this section.
4. In [address_book_tests](https://github.com/titusfortner/address_book_tests), change the default
   `base_url` in `spec/support/data/config.rb` from the old Heroku URL to `https://a.testaddressbook.com`.
   Its Selenium 3 / Watir 6 / webdrivers dependencies also need upgrading before it will run.
