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

      def ai(id)
        @http.get(ai_path(id))
      end

      def update_ai(id, body)
        @http.patch(ai_path(id), body)
      end

      def persona(id)
        @http.get(persona_path(id))
      end

      def update_persona(id, body)
        @http.patch(persona_path(id), body)
      end

      def auto_label(id)
        @http.get(auto_label_path(id))
      end

      def update_auto_label(id, body)
        @http.patch(auto_label_path(id), body)
      end

      def session_reminder(id)
        @http.get(session_reminder_path(id))
      end

      def update_session_reminder(id, body)
        @http.patch(session_reminder_path(id), body)
      end

      private

      def ai_path(id)
        "/channels/#{CGI.escape(id.to_s)}/ai"
      end

      def persona_path(id)
        "#{ai_path(id)}/persona"
      end

      def auto_label_path(id)
        "#{ai_path(id)}/auto-label"
      end

      def session_reminder_path(id)
        "#{ai_path(id)}/session-reminder"
      end
    end
  end
end
