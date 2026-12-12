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
