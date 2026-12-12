# frozen_string_literal: true

require "json"
require "uri"
require_relative "test_helper"

RFC7636_VERIFIER = "dBjftJeZ4CVP-mB92K27uhbUJU1p1r_wW1gFWFOEjXk"
RFC7636_CHALLENGE = "E9Melhoa2OwvFrEMTJguCHaoeK1t8URWbuGJSstw-cM"

class OAuthTest < Minitest::Test
  def test_code_challenge_s256_rfc7636
    assert_equal RFC7636_CHALLENGE, Omnider::Resources::OAuth.code_challenge_s256(RFC7636_VERIFIER)
  end

  def test_create_authorization_url
    client = Omnider::Client.new(api_key: "", base_uri: "https://rest.example.test")
    result = client.oauth.create_authorization_url(
      client_id: "omnider-mcp",
      redirect_uri: "https://app.example.com/oauth/callback",
      scope: ["contacts:list", "messages:send"],
      state: "demo-state",
      code_verifier: RFC7636_VERIFIER
    )

    assert_equal RFC7636_VERIFIER, result[:code_verifier]
    assert_equal RFC7636_CHALLENGE, result[:code_challenge]
    assert_equal "demo-state", result[:state]

    uri = URI(result[:url])
    assert_equal "rest.example.test", uri.host
    assert_equal "/oauth/authorize", uri.path
    qs = URI.decode_www_form(uri.query).to_h
    assert_equal "code", qs["response_type"]
    assert_equal "omnider-mcp", qs["client_id"]
    assert_equal "https://app.example.com/oauth/callback", qs["redirect_uri"]
    assert_equal "contacts:list messages:send", qs["scope"]
    assert_equal RFC7636_CHALLENGE, qs["code_challenge"]
    assert_equal "S256", qs["code_challenge_method"]
  end

  def test_create_authorization_url_requires_client_id
    client = Omnider::Client.new(api_key: "", base_uri: "https://rest.example.test")
    assert_raises(Omnider::Error) do
      client.oauth.create_authorization_url(client_id: "", redirect_uri: "https://app.example.com/cb")
    end
  end

  def test_exchange_code_without_auth_headers
    captured = {}

    stubs = Faraday::Adapter::Test::Stubs.new do |stub|
      stub.post("oauth/token") do |env|
        captured[:authorization] = env.request_headers["Authorization"]
        captured[:api_token] = env.request_headers["X-API-Token"]
        captured[:body] = JSON.parse(env.body)
        [200, { "Content-Type" => "application/json" }, JSON.generate({ "access_token" => "access-1" })]
      end
    end

    connection = Faraday.new(url: "https://rest.example.test/") do |f|
      f.adapter :test, stubs
    end
    client = Omnider::Client.new(api_key: "", base_uri: "https://rest.example.test", connection: connection)
    res = client.oauth.exchange_code(
      code: "auth-code",
      redirect_uri: "https://app.example.com/oauth/callback",
      client_id: "omnider-mcp",
      code_verifier: RFC7636_VERIFIER
    )

    assert_equal "access-1", res["access_token"]
    assert_nil captured[:authorization]
    assert_nil captured[:api_token]
    assert_equal(
      {
        "grant_type" => "authorization_code",
        "code" => "auth-code",
        "redirect_uri" => "https://app.example.com/oauth/callback",
        "client_id" => "omnider-mcp",
        "code_verifier" => RFC7636_VERIFIER
      },
      captured[:body]
    )
    stubs.verify_stubbed_calls
  end
end