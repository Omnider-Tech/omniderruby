# frozen_string_literal: true

module Omnider
  module Resources
    class Messages
      def initialize(http)
        @http = http
      end

      def status(id)
        @http.get("/messages/#{CGI.escape(id.to_s)}/status")
      end
    end
  end
end
