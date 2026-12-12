# frozen_string_literal: true

require "json"
require "uri"
require_relative "test_helper"

class CatalogResourcesTest < Minitest::Test
  OK_LIST = {
    "success" => true,
    "data" => [{ "id" => "x1", "name" => "A" }],
    "meta" => { "total" => 1, "page" => 1, "limit" => 500, "pages" => 1 }
  }.freeze

  def test_labels_list
    captured = {}
    stubs = Faraday::Adapter::Test::Stubs.new do |stub|
      stub.get("labels") do |env|
        captured[:path] = env.url.path
        captured[:query] = URI.decode_www_form(env.url.query || "").to_h
        [200, { "Content-Type" => "application/json" }, JSON.generate(OK_LIST)]
      end
    end
    client = client_with_stubs(stubs)
    res = client.labels.list(page: 2)
    assert_equal "/labels", captured[:path]
    assert_equal "2", captured[:query]["page"]
    assert_equal "x1", res["data"][0]["id"]
    stubs.verify_stubbed_calls
  end

  def test_departments_list
    captured = {}
    stubs = Faraday::Adapter::Test::Stubs.new do |stub|
      stub.get("departments") do |env|
        captured[:path] = env.url.path
        [200, { "Content-Type" => "application/json" }, JSON.generate(OK_LIST)]
      end
    end
    client = client_with_stubs(stubs)
    client.departments.list(page: 1)
    assert_equal "/departments", captured[:path]
    stubs.verify_stubbed_calls
  end

  def test_agents_list_with_department
    captured = {}
    stubs = Faraday::Adapter::Test::Stubs.new do |stub|
      stub.get("agents") do |env|
        captured[:query] = URI.decode_www_form(env.url.query || "").to_h
        [200, { "Content-Type" => "application/json" }, JSON.generate(OK_LIST)]
      end
    end
    client = client_with_stubs(stubs)
    client.agents.list(page: 1, department_id: "dep1")
    assert_equal "dep1", captured[:query]["department_id"]
    stubs.verify_stubbed_calls
  end

  def test_templates_list_and_retrieve
    calls = []
    stubs = Faraday::Adapter::Test::Stubs.new do |stub|
      stub.get("templates") do |env|
        calls << env.url.path
        q = URI.decode_www_form(env.url.query || "").to_h
        assert_equal "siparis", q["search"]
        assert_equal "text", q["message_type"]
        assert_equal "true", q["is_active"]
        assert_equal "order", q["tag"]
        [200, { "Content-Type" => "application/json" }, JSON.generate(OK_LIST)]
      end
      stub.get("templates/t1") do |env|
        calls << env.url.path
        [200, { "Content-Type" => "application/json" },
         JSON.generate({ "success" => true, "data" => { "id" => "t1", "title" => "Hi" } })]
      end
    end
    client = client_with_stubs(stubs)
    client.templates.list(
      page: 1,
      search: "siparis",
      message_type: "text",
      is_active: true,
      tag: "order"
    )
    detail = client.templates.retrieve("t1")
    assert_equal %w[/templates /templates/t1], calls
    assert_equal "t1", detail["data"]["id"]
    stubs.verify_stubbed_calls
  end

  def test_whatsapp_templates_list_and_retrieve
    calls = []
    stubs = Faraday::Adapter::Test::Stubs.new do |stub|
      stub.get("whatsapp-templates") do |env|
        calls << env.url.path
        q = URI.decode_www_form(env.url.query || "").to_h
        assert_equal "ch_wa", q["channel_id"]
        assert_equal "siparis", q["search"]
        assert_equal "tr", q["language"]
        assert_equal "APPROVED", q["meta_status"]
        assert_equal "SUBMITTED", q["local_status"]
        [200, { "Content-Type" => "application/json" }, JSON.generate(OK_LIST)]
      end
      stub.get("whatsapp-templates/wt1") do |env|
        calls << env.url.path
        [200, { "Content-Type" => "application/json" },
         JSON.generate({ "success" => true, "data" => { "id" => "wt1", "name" => "order" } })]
      end
    end
    client = client_with_stubs(stubs)
    client.whatsapp_templates.list(
      channel_id: "ch_wa",
      page: 1,
      search: "siparis",
      language: "tr",
      meta_status: "APPROVED",
      local_status: "SUBMITTED"
    )
    detail = client.whatsapp_templates.retrieve("wt1")
    assert_equal %w[/whatsapp-templates /whatsapp-templates/wt1], calls
    assert_equal "wt1", detail["data"]["id"]
    stubs.verify_stubbed_calls
  end

  private

  def client_with_stubs(stubs)
    connection = Faraday.new(url: "https://rest.example.test/") do |f|
      f.adapter :test, stubs
    end
    Omnider::Client.new(api_key: "od_test", base_uri: "https://rest.example.test", connection: connection)
  end
end