# frozen_string_literal: true

module Omnider
  module Resources
    class WhatsappTemplates
      def initialize(http)
        @http = http
      end

      def list(params = {})
        query = {}
        %i[channel_id page search language meta_status local_status].each do |key|
          query[key] = params[key] if params.key?(key) && !params[key].nil?
        end
        @http.get("/whatsapp-templates", query)
      end

      def retrieve(id)
        @http.get("/whatsapp-templates/#{CGI.escape(id.to_s)}")
      end
    end
  end
end