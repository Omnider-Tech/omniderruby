# Agent notes — omniderruby

## Amaç

RubyGems paketi **`omnider`**: Omnider REST API Ruby client (Rails / Sinatra / script).

## Bağımsızlık

- Diğer Omnider SDK’lara gem/path bağımlılığı yok.
- Faraday yalnızca HTTP transport.

## Kimlik

| | |
|--|--|
| Gem | `omnider` |
| Ruby | `>= 3.1` |
| HTTP | Faraday `>= 2.7` |
| Base URI | `https://rest.omnider.com` |

## Superpowers

Orta/büyük işlerde brainstorm → plan → TDD. Küçük fix’te atlanabilir.

## Kaynak gerçek

- `omniderweb2` API reference
- `omniderrest/routes/`

## Hedef klasör yapısı

```
omniderruby/
  lib/
    omnider.rb
    omnider/
      version.rb
      client.rb
      http.rb
      errors.rb
      resources/
        contacts.rb
        conversations.rb
        emails.rb
        …
  test/ veya spec/
  omnider.gemspec
  Gemfile
  README.md
  AGENTS.md
```

## Responses (v1)

- JSON → **Hash / Array** (`JSON.parse`).
- Dry-struct / ayrı DTO gem’i v1’de yok.
- Hatalar: `Omnider::ApiError` + status + body Hash.

```ruby
res = client.contacts.list(page: 1)
id = res.dig("data", 0, "id")
```

## Resource sırası

Http/Auth/Errors → Contacts → Conversations (+ send) → Emails → kalanlar.

## Kurallar

- Public API `Omnider::Client` üzerinden resource accessor’lar.
- `bundle exec` ile test; secrets commit etme.

## Commit

Kullanıcı istemeden commit/push yok.

## Integration tests

- Secrets: gitignored `.env` (see `.env.example`). Never commit tokens.
- Vars: `OMNIDER_BASE_URI`, `OMNIDER_API_TOKEN`, `OMNIDER_REFRESH_TOKEN`.
- Live tests skip when those vars are unset.
