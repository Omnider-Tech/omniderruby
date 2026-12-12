# frozen_string_literal: true

require "cgi"
require "json"
require "faraday"

module Omnider
  class HttpClient
    attr_reader :base_uri, :api_key

    def initialize(base_uri:, api_key:, timeout: 30, connection: nil)
      @base_uri = base_uri.to_s.sub(%r{/\z}, "")
      @api_key = api_key
      @connection = connection || Faraday.new(url: "#{@base_uri}/") do |f|
        f.options.timeout = timeout
        f.adapter Faraday.default_adapter
      end
    end

    def get(path, query = {})
      request("get", path, query: query)
    end

    def post(path, body = nil)
      request("post", path, body: body)
    end

    def post_public(path, body = nil)
      request("post", path, body: body, public: true)
    end

    def put(path, body = nil)
      request("put", path, body: body)
    end

    def patch(path, body = nil)
      request("patch", path, body: body)
    end

    def delete(path, query = {})
      request("delete", path, query: query)
    end

    def request(method, path, query: {}, body: nil, public: false)
      uri = path.to_s.sub(%r{\A/}, "")
      qs = build_query(query)
      uri = qs.empty? ? uri : "#{uri}?#{qs}"

      headers = { "Accept" => "application/json" }
      unless public || @api_key.nil? || @api_key.empty?
        headers["Authorization"] = "Bearer #{@api_key}"
        headers["X-API-Token"] = @api_key
      end
      headers["Content-Type"] = "application/json" unless body.nil?

      response = @connection.run_request(method.to_sym, uri, body.nil? ? nil : JSON.generate(body), headers)
      parsed = parse_body(response.body)

      unless response.success?
        raise ApiError.new(message_from_body(parsed, response.status), status_code: response.status, body: parsed)
      end

      return {} if parsed.nil?
      return { "raw" => parsed } if parsed.is_a?(String)

      parsed
    rescue Faraday::Error => e
      raise Error, e.message
    end

    private

    def build_query(query)
      parts = []
      query.each do |key, value|
        next if value.nil?

        if value.is_a?(Array)
          value.each do |item|
            next if item.nil?

            parts << "#{CGI.escape(key.to_s)}=#{CGI.escape(item.to_s)}"
          end
        else
          parts << "#{CGI.escape(key.to_s)}=#{CGI.escape(value.to_s)}"
        end
      end
      parts.join("&")
    end

    def parse_body(raw)
      return nil if raw.nil? || raw.empty?

      JSON.parse(raw)
    rescue JSON::ParserError
      raw
    end

    def message_from_body(body, status)
      if body.is_a?(Hash)
        return body["error"] if body["error"].is_a?(String) && !body["error"].empty?
        return body["message"] if body["message"].is_a?(String) && !body["message"].empty?
      end
      return body if body.is_a?(String) && !body.empty?

      "Omnider API request failed with status #{status}"
    end
  end
end
