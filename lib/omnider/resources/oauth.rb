# frozen_string_literal: true

require "base64"
require "cgi"
require "openssl"
require "securerandom"

module Omnider
  module Resources
    # OAuth 2.1 Authorization Code + PKCE (S256).
    class OAuth
      VERIFIER_ALPHABET = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-._~"

      def initialize(http)
        @http = http
      end

      def create_authorization_url(client_id:, redirect_uri:, scope: nil, state: nil, code_verifier: nil)
        client_id = client_id.to_s.strip
        redirect_uri = redirect_uri.to_s.strip
        raise Error, "client_id is required." if client_id.empty?
        raise Error, "redirect_uri is required." if redirect_uri.empty?

        state_out = state.to_s.strip
        state_out = random_url_safe(32) if state_out.empty?

        verifier = code_verifier.to_s.strip
        verifier = random_url_safe(64) if verifier.empty?
        assert_valid_code_verifier!(verifier)
        challenge = code_challenge_s256(verifier)

        query = {
          "response_type" => "code",
          "client_id" => client_id,
          "redirect_uri" => redirect_uri,
          "state" => state_out,
          "code_challenge" => challenge,
          "code_challenge_method" => "S256"
        }
        query["scope"] = normalize_scope(scope) unless scope.nil? || scope == ""

        url = "#{@http.base_uri}/oauth/authorize?#{build_query(query)}"
        {
          url: url,
          state: state_out,
          code_verifier: verifier,
          code_challenge: challenge
        }
      end

      def exchange_code(code:, redirect_uri:, client_id:, code_verifier:)
        code = code.to_s.strip
        redirect_uri = redirect_uri.to_s.strip
        client_id = client_id.to_s.strip
        if code.empty? || redirect_uri.empty? || client_id.empty? || code_verifier.to_s.empty?
          raise Error, "code, redirect_uri, client_id, and code_verifier are required."
        end

        @http.post_public(
          "/oauth/token",
          {
            "grant_type" => "authorization_code",
            "code" => code,
            "redirect_uri" => redirect_uri,
            "client_id" => client_id,
            "code_verifier" => code_verifier
          }
        )
      end

      def refresh(refresh_token:, client_id:)
        refresh_token = refresh_token.to_s.strip
        client_id = client_id.to_s.strip
        raise Error, "refresh_token and client_id are required." if refresh_token.empty? || client_id.empty?

        @http.post_public(
          "/oauth/token",
          {
            "grant_type" => "refresh_token",
            "refresh_token" => refresh_token,
            "client_id" => client_id
          }
        )
      end

      def self.code_challenge_s256(verifier)
        digest = OpenSSL::Digest::SHA256.digest(verifier)
        Base64.urlsafe_encode64(digest).delete("=")
      end

      private

      def random_url_safe(length)
        Array.new(length) { VERIFIER_ALPHABET[SecureRandom.random_number(VERIFIER_ALPHABET.length)] }.join
      end

      def assert_valid_code_verifier!(verifier)
        return if verifier.length.between?(43, 128) && verifier.match?(/\A[A-Za-z0-9\-._~]+\z/)

        raise Error, "code_verifier must be 43–128 characters from [A-Za-z0-9-._~]."
      end

      def code_challenge_s256(verifier)
        self.class.code_challenge_s256(verifier)
      end

      def normalize_scope(scope)
        if scope.is_a?(Array)
          scope.map(&:to_s).map(&:strip).reject(&:empty?).join(" ")
        else
          scope.to_s.strip
        end
      end

      def build_query(query)
        query.map { |key, value| "#{CGI.escape(key.to_s)}=#{CGI.escape(value.to_s)}" }.join("&")
      end
    end
  end
end