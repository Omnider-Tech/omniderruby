# omnider (Ruby)

Official Ruby SDK for the Omnider REST API.

## Requirements

- Ruby **3.1+**
- Bundler

## Install

```bash
gem install omnider
```

Or Gemfile:

```ruby
gem "omnider", "~> 0.1"
```

## Quick start

```ruby
require "omnider"

client = Omnider::Client.new(api_key: ENV.fetch("OMNIDER_API_KEY", "od_..."))
puts client.base_uri
```

## Develop

```bash
bundle install
```

## Package

| Field | Value |
|-------|-------|
| RubyGems | `omnider` |
| License | MIT |

## Contacts

| Method | HTTP |
|--------|------|
| `contacts.list` / `List` / `list` | `GET /contacts` |
| `contacts.find` | `GET /contacts/find` |
| `contacts.retrieve` | `GET /contacts/:id` |
| `contacts.create` | `POST /contacts` |
| `contacts.capture` | `POST /contacts/capture` |
| `contacts.update` | `PUT /contacts/:id` |
| `contacts.upsert` | `PUT /contacts/update` |

Auth: `Authorization: Bearer` + `X-API-Token`. Responses are native maps/dicts/objects.

## OAuth (Authorization Code + PKCE S256)

Empty API key is allowed for the OAuth bootstrap flow:

```ruby
client = Omnider::Client.new(api_key: "", base_uri: "https://rest.omnider.com")
auth = client.oauth.create_authorization_url(
  client_id: "my-app",
  redirect_uri: "https://app.example.com/oauth/callback",
  scope: ["contacts:list"]
)
tokens = client.oauth.exchange_code(
  code: "...",
  redirect_uri: "https://app.example.com/oauth/callback",
  client_id: "my-app",
  code_verifier: auth[:code_verifier]
)
refreshed = client.oauth.refresh(refresh_token: tokens["refresh_token"], client_id: "my-app")
```
