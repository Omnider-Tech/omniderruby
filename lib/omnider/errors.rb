# frozen_string_literal: true

module Omnider
  class Error < StandardError; end

  class ApiError < Error
    attr_reader :status_code, :body

    def initialize(message, status_code:, body: nil)
      super(message)
      @status_code = status_code
      @body = body
    end
  end
end
