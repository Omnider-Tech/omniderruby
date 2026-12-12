# frozen_string_literal: true

module Omnider
  module Resources
    class Agents
      def initialize(http)
        @http = http
      end

      def list(params = {})
        query = {}
        %i[page department_id].each do |key|
          query[key] = params[key] if params.key?(key) && !params[key].nil?
        end
        @http.get("/agents", query)
      end
    end
  end
end