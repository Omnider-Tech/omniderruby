# frozen_string_literal: true

module Omnider
  module Resources
    class Appointments
      def initialize(http)
        @http = http
      end

      def availability(params = {})
        query = {}
        query[:date] = params[:date] if params.key?(:date) && !params[:date].nil?
        @http.get("/appointments/availability", query)
      end

      def create(body)
        @http.post("/appointments", body)
      end

      def retrieve(id)
        @http.get("/appointments/#{CGI.escape(id.to_s)}")
      end

      def cancel(id, body = { status: "cancelled" })
        @http.patch("/appointments/#{CGI.escape(id.to_s)}", body)
      end
    end
  end
end
