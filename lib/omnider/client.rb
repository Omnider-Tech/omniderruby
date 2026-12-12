# frozen_string_literal: true

module Omnider
  # Omnider REST API client.
  class Client
    DEFAULT_BASE_URI = "https://rest.omnider.com"

    attr_reader :api_key, :base_uri

    def initialize(api_key:, base_uri: DEFAULT_BASE_URI, timeout: 30, connection: nil)
      raise Error, "Omnider API key must not be empty." if api_key.nil? || api_key.empty?

      @api_key = api_key
      @base_uri = base_uri.to_s.sub(%r{/\z}, "")
      @http = HttpClient.new(base_uri: @base_uri, api_key: @api_key, timeout: timeout, connection: connection)
      @contacts = nil
    end

    def contacts
      @contacts ||= Resources::Contacts.new(@http)
    end
  end
end
