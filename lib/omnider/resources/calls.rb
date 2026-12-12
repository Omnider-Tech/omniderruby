# frozen_string_literal: true

module Omnider
  module Resources
    class Calls
      def initialize(http)
        @http = http
      end

      def list(params = {})
        query = {}
        %i[page limit channel_id direction status from to].each do |key|
          query[key] = params[key] if params.key?(key) && !params[key].nil?
        end
        @http.get("/calls", query)
      end

      def retrieve(id)
        @http.get("/calls/#{CGI.escape(id.to_s)}")
      end

      def dial(body)
        @http.post("/calls/dial", body)
      end
    end
  end
end
