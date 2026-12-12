# frozen_string_literal: true

require "minitest/autorun"
require_relative "../lib/omnider"

def load_omnider_env!
  path = File.expand_path("../.env", __dir__)
  return unless File.file?(path)

  File.foreach(path) do |raw|
    line = raw.strip
    next if line.empty? || line.start_with?("#") || !line.include?("=")

    key, value = line.split("=", 2)
    key = key.strip
    value = value.strip.gsub(/\A['"]|['"]\z/, "")
    ENV[key] = value if key != "" && !ENV.key?(key)
  end
end

load_omnider_env!
