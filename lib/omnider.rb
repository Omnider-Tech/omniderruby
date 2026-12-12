# frozen_string_literal: true

require "cgi"
require_relative "omnider/version"
require_relative "omnider/errors"
require_relative "omnider/http"
require_relative "omnider/resources/contacts"
require_relative "omnider/resources/oauth"
require_relative "omnider/resources/labels"
require_relative "omnider/resources/departments"
require_relative "omnider/resources/agents"
require_relative "omnider/resources/templates"
require_relative "omnider/resources/whatsapp_templates"
require_relative "omnider/resources/campaigns"
require_relative "omnider/resources/channels"
require_relative "omnider/resources/appointments"
require_relative "omnider/resources/calls"
require_relative "omnider/resources/messages"
require_relative "omnider/resources/emails"
require_relative "omnider/resources/conversations"
require_relative "omnider/client"

module Omnider
end
