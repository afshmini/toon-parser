# frozen_string_literal: true

begin
  require "rails"

  module ToonParser
  # Controller helpers for TOON format
  module ControllerHelpers
    extend ActiveSupport::Concern

    included do
      # Set default format to TOON for API controllers
      # Override in your controller if needed:
      # before_action :set_toon_format
    end

    # Render TOON response
    #
    # @param data [Hash, Array] Data to render as TOON
    # @param options [Hash] Render options
    #
    # @example
    #   def index
    #     @users = User.all
    #     render toon: { users: @users }
    #   end
    def render_toon(data, options = {})
      render options.merge(toon: data)
    end

    # Parse TOON request body
    #
    # @return [Hash, Array] Parsed request body
    #
    # @example
    #   def create
    #     data = parse_toon_request
    #     @user = User.create(data)
    #     render toon: @user
    #   end
    def parse_toon_request
      return {} unless request.content_type&.include?("application/toon")

      ToonParser.parse(request.body.read)
    end

    # Set default format to TOON
    #
    # @example
    #   class ApiController < ApplicationController
    #     before_action :set_toon_format
    #   end
    def set_toon_format
      request.format = :toon if request.format == :html || request.format == Mime[:html]
    end

    # Respond to TOON format
    #
    # @example
    #   respond_to do |format|
    #     format.toon { render toon: @users }
    #     format.json { render json: @users }
    #   end
    def respond_to_toon(data, options = {})
      respond_to do |format|
        format.toon { render options.merge(toon: data) }
        format.json { render options.merge(json: data) }
      end
    end
  end
end

  # Auto-include in ActionController::Base if Rails is available
  if defined?(ActionController::Base)
    ActionController::Base.include ToonParser::ControllerHelpers
  end
rescue LoadError
  # Rails is not available, skip controller helpers
end

