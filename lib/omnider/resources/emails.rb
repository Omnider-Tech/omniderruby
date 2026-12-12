# frozen_string_literal: true

module Omnider
  module Resources
    class Emails
      def initialize(http)
        @http = http
      end

      def list(params = {})
        query = {}
        %i[page channel_id contact_id status search platform].each do |key|
          query[key] = params[key] if params.key?(key) && !params[key].nil?
        end
        if params.key?(:unread) && !params[:unread].nil?
          unread = params[:unread]
          query[:unread] =
            if unread.is_a?(TrueClass) || unread.is_a?(FalseClass)
              unread ? "true" : "false"
            else
              unread
            end
        end
        @http.get("/emails", query)
      end

      def find(params = {})
        query = {}
        %i[contact_id email channel_id].each do |key|
          query[key] = params[key] if params.key?(key) && !params[key].nil?
        end
        @http.get("/emails/find", query)
      end

      def messages(id, params = {})
        query = {}
        query[:page] = params[:page] if params.key?(:page) && !params[:page].nil?
        @http.get("/emails/#{CGI.escape(id.to_s)}/messages", query)
      end

      def send(body)
        @http.post("/emails/send", body)
      end

      def reply(conversation_id, body)
        @http.post("/emails/#{CGI.escape(conversation_id.to_s)}/reply", body)
      end

      def status(id)
        @http.get("/emails/#{CGI.escape(id.to_s)}/status")
      end
    end
  end
end
