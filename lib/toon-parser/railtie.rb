# frozen_string_literal: true

begin
  require "rails"

  module ToonParser
    # Rails integration for TOON format
    class Railtie < Rails::Railtie
      initializer "toon_parser.register_mime_type" do |app|
        # Register TOON MIME type
        Mime::Type.register "application/toon", :toon
        Mime::Type.register_alias "application/toon", :toon
      end

      initializer "toon_parser.register_renderer" do |app|
        # Register TOON renderer
        ActionController::Renderers.add :toon do |obj, options|
          self.content_type ||= Mime[:toon]
          self.response_body = ToonParser.serialize(obj)
        end
      end

      initializer "toon_parser.parameter_parser" do |app|
        # Register TOON parameter parser for request bodies
        ActionDispatch::Request.parameter_parsers[:toon] = lambda do |raw_post|
          ToonParser.parse(raw_post)
        end
      end
    end
  end
rescue LoadError
  # Rails is not available, skip Railtie
end

