# frozen_string_literal: true

module Omnider
  module Resources
    class Conversations
      def initialize(http)
        @http = http
      end

      def list(params = {})
        query = {}
        %i[page channel_id contact_id platform status search].each do |key|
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
        @http.get("/conversations", query)
      end

      def find(params = {})
        query = {}
        %i[contact_id phone channel_id].each do |key|
          query[key] = params[key] if params.key?(key) && !params[key].nil?
        end
        @http.get("/conversations/find", query)
      end

      def messages(id, params = {})
        query = {}
        query[:page] = params[:page] if params.key?(:page) && !params[:page].nil?
        @http.get("/conversations/#{CGI.escape(id.to_s)}/messages", query)
      end

      def send(body)
        @http.post("/conversations/send", body)
      end

      def assign(id, body)
        @http.patch("/conversations/#{CGI.escape(id.to_s)}/assign", body)
      end

      def close(id)
        @http.patch("/conversations/#{CGI.escape(id.to_s)}/close")
      end

      def reopen(id)
        @http.patch("/conversations/#{CGI.escape(id.to_s)}/reopen")
      end

      def add_label(id, label_id)
        @http.put("/conversations/#{CGI.escape(id.to_s)}/labels/#{CGI.escape(label_id.to_s)}")
      end

      def remove_label(id, label_id)
        @http.delete("/conversations/#{CGI.escape(id.to_s)}/labels/#{CGI.escape(label_id.to_s)}")
      end
    end
  end
end
