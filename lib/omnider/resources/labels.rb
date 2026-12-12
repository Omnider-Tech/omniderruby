# frozen_string_literal: true

module Omnider
  module Resources
    class Labels
      def initialize(http)
        @http = http
      end

      def list(params = {})
        query = {}
        query[:page] = params[:page] if params.key?(:page) && !params[:page].nil?
        @http.get("/labels", query)
      end
    end
  end
end