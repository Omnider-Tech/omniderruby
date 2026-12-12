# frozen_string_literal: true

require_relative "test_helper"

class ContactsIntegrationTest < Minitest::Test
  def test_list_contacts_live
    token = ENV["OMNIDER_API_TOKEN"].to_s
    base = ENV["OMNIDER_BASE_URI"].to_s
    skip "Set OMNIDER_BASE_URI and OMNIDER_API_TOKEN in .env (see .env.example)." if token.empty? || base.empty?

    client = Omnider::Client.new(api_key: token, base_uri: base)
    response = client.contacts.list(page: 1)
    assert_equal true, response["success"]
    assert_kind_of Array, response["data"]
  end
end
