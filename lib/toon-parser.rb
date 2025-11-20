# frozen_string_literal: true

require_relative "toon-parser/version"

module ToonParser
  class Error < StandardError; end
end

require_relative "toon-parser/parser"
require_relative "toon-parser/serializer"
require_relative "toon-parser/api"

# Load Rails integration if Rails is available
begin
  require "rails"
  require_relative "toon-parser/railtie"
  require_relative "toon-parser/controller_helpers"
rescue LoadError
  # Rails is not available, skip Rails integration
end

module ToonParser

  # Parse a TOON string into Ruby objects
  #
  # @param toon_string [String] The TOON formatted string
  # @return [Hash, Array] Parsed Ruby object
  #
  # @example
  #   ToonParser.parse("users[2]{id,name}:\n  1,Alice\n  2,Bob")
  #   # => {"users" => [{"id" => 1, "name" => "Alice"}, {"id" => 2, "name" => "Bob"}]}
  def self.parse(toon_string)
    Parser.new.parse(toon_string)
  end

  # Serialize Ruby objects into TOON format
  #
  # @param data [Hash, Array] Ruby object to serialize
  # @return [String] TOON formatted string
  #
  # @example
  #   ToonParser.serialize({"users" => [{"id" => 1, "name" => "Alice"}]})
  #   # => "users[1]{id,name}:\n  1,Alice"
  def self.serialize(data)
    Serializer.new.serialize(data)
  end

  # Parse a TOON file
  #
  # @param file_path [String] Path to the TOON file
  # @return [Hash, Array] Parsed Ruby object
  def self.parse_file(file_path)
    content = File.read(file_path)
    parse(content)
  end

  # Serialize Ruby objects to a TOON file
  #
  # @param data [Hash, Array] Ruby object to serialize
  # @param file_path [String] Path where to save the TOON file
  def self.serialize_to_file(data, file_path)
    content = serialize(data)
    File.write(file_path, content)
  end
end

