# frozen_string_literal: true

module Omnider
  # Omnider REST API client.
  class Client
    DEFAULT_BASE_URI = "https://rest.omnider.com"

    attr_reader :api_key, :base_uri

    def initialize(api_key: "", base_uri: DEFAULT_BASE_URI, timeout: 30, connection: nil)
      @api_key = api_key.to_s
      @base_uri = base_uri.to_s.sub(%r{/\z}, "")
      @http = HttpClient.new(base_uri: @base_uri, api_key: @api_key, timeout: timeout, connection: connection)
      @contacts = nil
      @oauth = nil
      @labels = nil
      @departments = nil
      @agents = nil
      @templates = nil
      @whatsapp_templates = nil
      @campaigns = nil
      @channels = nil
      @appointments = nil
      @calls = nil
      @messages = nil
      @emails = nil
      @conversations = nil
    end

    def contacts
      @contacts ||= Resources::Contacts.new(@http)
    end

    def oauth
      @oauth ||= Resources::OAuth.new(@http)
    end

    def labels
      @labels ||= Resources::Labels.new(@http)
    end

    def departments
      @departments ||= Resources::Departments.new(@http)
    end

    def agents
      @agents ||= Resources::Agents.new(@http)
    end

    def templates
      @templates ||= Resources::Templates.new(@http)
    end

    def whatsapp_templates
      @whatsapp_templates ||= Resources::WhatsappTemplates.new(@http)
    end

    def campaigns
      @campaigns ||= Resources::Campaigns.new(@http)
    end

    def channels
      @channels ||= Resources::Channels.new(@http)
    end

    def appointments
      @appointments ||= Resources::Appointments.new(@http)
    end

    def calls
      @calls ||= Resources::Calls.new(@http)
    end

    def messages
      @messages ||= Resources::Messages.new(@http)
    end

    def emails
      @emails ||= Resources::Emails.new(@http)
    end

    def conversations
      @conversations ||= Resources::Conversations.new(@http)
    end
  end
end
