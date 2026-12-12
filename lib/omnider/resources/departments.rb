# frozen_string_literal: true

module Omnider
  module Resources
    class Departments
      def initialize(http)
        @http = http
      end

      def list(params = {})
        query = {}
        query[:page] = params[:page] if params.key?(:page) && !params[:page].nil?
        @http.get("/departments", query)
      end
    end
  end
end