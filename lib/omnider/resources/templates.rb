# frozen_string_literal: true

module Omnider
  module Resources
    class Templates
      def initialize(http)
        @http = http
      end

      def list(params = {})
        query = {}
        %i[page search message_type tag].each do |key|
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
        @http.get("/templates", query)
      end

      def retrieve(id)
        @http.get("/templates/#{CGI.escape(id.to_s)}")
      end
    end
  end
end