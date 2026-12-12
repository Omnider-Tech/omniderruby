# frozen_string_literal: true

module Omnider
  module Resources
    # Contacts resource — mirrors omniderrest /contacts routes.
    class Contacts
      def initialize(http)
        @http = http
      end

      def list(params = {})
        query = {}
        %i[page search channel_id platform].each do |key|
          query[key] = params[key] if params.key?(key) && !params[key].nil?
        end
        @http.get("/contacts", query)
      end

      def find(params = {})
        query = {}
        %i[phone whatsapp email].each do |key|
          query[key] = params[key] if params.key?(key) && !params[key].nil?
        end
        @http.get("/contacts/find", query)
      end

      def retrieve(id)
        @http.get("/contacts/#{CGI.escape(id.to_s)}")
      end

      def create(body)
        @http.post("/contacts", body)
      end

      def capture(body)
        @http.post("/contacts/capture", body)
      end

      def update(id, body)
        @http.put("/contacts/#{CGI.escape(id.to_s)}", body)
      end

      def upsert(body)
        @http.put("/contacts/update", body)
      end
    end
  end
end
