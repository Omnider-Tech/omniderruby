# frozen_string_literal: true

module Omnider
  module Resources
    class Channels
      def initialize(http)
        @http = http
      end

      def list(params = {})
        query = {}
        %i[page platform].each do |key|
          query[key] = params[key] if params.key?(key) && !params[key].nil?
        end
        if params.key?(:is_active) && !params[:is_active].nil?
          active = params[:is_active]
          query[:is_active] =
            if active.is_a?(TrueClass) || active.is_a?(FalseClass)
              active ? "true" : "false"
            else
              active
            end
        end
        @http.get("/channels", query)
      end

      def connection(id)
        @http.get("/channels/#{CGI.escape(id.to_s)}/connection")
      end
    end
  end
end
