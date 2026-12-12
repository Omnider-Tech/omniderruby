# frozen_string_literal: true

module Omnider
  # Omnider REST API client.
  class Client
    DEFAULT_BASE_URI = "https://rest.omnider.com"

    attr_reader :api_key, :base_uri

    def initialize(api_key: "", base_uri: DEFAULT_BASE_URI, timeout: 30, connection: nil)
      @api_key = api_key.to_s
      @base_uri = base_uri.to_s.sub(%r{/\z}, "")
      @http = HttpClient.new(base_uri: @base_uri, api_key: @api_key, timeout: timeout, connection: connection)
      @contacts = nil
      @oauth = nil
    end

    def contacts
      @contacts ||= Resources::Contacts.new(@http)
    end

    def oauth
      @oauth ||= Resources::OAuth.new(@http)
    end
  end
end
