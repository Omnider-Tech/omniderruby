# frozen_string_literal: true

module Omnider
  module Resources
    class Campaigns
      def initialize(http)
        @http = http
      end

      def list(params = {})
        query = {}
        %i[page search channel_id status].each do |key|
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
        @http.get("/campaigns", query)
      end
    end
  end
end
