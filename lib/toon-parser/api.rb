# frozen_string_literal: true

require "net/http"
require "uri"

module ToonParser
  # API helpers for handling TOON-formatted requests and responses
  class API
    class APIError < Error; end

    def initialize(base_url, headers: {})
      @base_url = base_url
      @default_headers = {
        "Content-Type" => "application/toon",
        "Accept" => "application/toon"
      }.merge(headers)
    end

    # Make a GET request and parse TOON response
    #
    # @param path [String] API endpoint path
    # @param headers [Hash] Additional headers
    # @return [Hash, Array] Parsed response data
    def get(path, headers: {})
      uri = URI.join(@base_url, path)
      http = Net::HTTP.new(uri.host, uri.port)
      http.use_ssl = uri.scheme == "https"

      request = Net::HTTP::Get.new(uri.request_uri)
      merge_headers(request, headers)

      response = http.request(request)
      handle_response(response)
    end

    # Make a POST request with TOON body and parse TOON response
    #
    # @param path [String] API endpoint path
    # @param data [Hash, Array] Data to send (will be serialized to TOON)
    # @param headers [Hash] Additional headers
    # @return [Hash, Array] Parsed response data
    def post(path, data: nil, headers: {})
      uri = URI.join(@base_url, path)
      http = Net::HTTP.new(uri.host, uri.port)
      http.use_ssl = uri.scheme == "https"

      request = Net::HTTP::Post.new(uri.request_uri)
      merge_headers(request, headers)

      if data
        toon_body = Serializer.new.serialize(data)
        request.body = toon_body
      end

      response = http.request(request)
      handle_response(response)
    end

    # Make a PUT request with TOON body and parse TOON response
    #
    # @param path [String] API endpoint path
    # @param data [Hash, Array] Data to send (will be serialized to TOON)
    # @param headers [Hash] Additional headers
    # @return [Hash, Array] Parsed response data
    def put(path, data: nil, headers: {})
      uri = URI.join(@base_url, path)
      http = Net::HTTP.new(uri.host, uri.port)
      http.use_ssl = uri.scheme == "https"

      request = Net::HTTP::Put.new(uri.request_uri)
      merge_headers(request, headers)

      if data
        toon_body = Serializer.new.serialize(data)
        request.body = toon_body
      end

      response = http.request(request)
      handle_response(response)
    end

    # Make a PATCH request with TOON body and parse TOON response
    #
    # @param path [String] API endpoint path
    # @param data [Hash, Array] Data to send (will be serialized to TOON)
    # @param headers [Hash] Additional headers
    # @return [Hash, Array] Parsed response data
    def patch(path, data: nil, headers: {})
      uri = URI.join(@base_url, path)
      http = Net::HTTP.new(uri.host, uri.port)
      http.use_ssl = uri.scheme == "https"

      request = Net::HTTP::Patch.new(uri.request_uri)
      merge_headers(request, headers)

      if data
        toon_body = Serializer.new.serialize(data)
        request.body = toon_body
      end

      response = http.request(request)
      handle_response(response)
    end

    # Make a DELETE request and parse TOON response
    #
    # @param path [String] API endpoint path
    # @param headers [Hash] Additional headers
    # @return [Hash, Array] Parsed response data
    def delete(path, headers: {})
      uri = URI.join(@base_url, path)
      http = Net::HTTP.new(uri.host, uri.port)
      http.use_ssl = uri.scheme == "https"

      request = Net::HTTP::Delete.new(uri.request_uri)
      merge_headers(request, headers)

      response = http.request(request)
      handle_response(response)
    end

    private

    def merge_headers(request, additional_headers)
      all_headers = @default_headers.merge(additional_headers)
      all_headers.each do |key, value|
        request[key] = value
      end
    end

    def handle_response(response)
      unless response.is_a?(Net::HTTPSuccess)
        raise APIError, "HTTP #{response.code}: #{response.message}"
      end

      content_type = response["Content-Type"] || ""
      body = response.body

      # Check if response is TOON format
      if content_type.include?("application/toon") || content_type.include?("text/toon")
        Parser.new.parse(body)
      else
        # Try to parse anyway if it looks like TOON
        if body.strip.match?(/^[a-zA-Z_].*\[.*\]\{.*\}:|^\[.*\]\{.*\}:/)
          Parser.new.parse(body)
        else
          body
        end
      end
    end
  end

  # Convenience method to create an API client
  #
  # @param base_url [String] Base URL for the API
  # @param headers [Hash] Default headers
  # @return [API] API client instance
  #
  # @example
  #   api = ToonParser.api("https://api.example.com")
  #   users = api.get("/users")
  def self.api(base_url, headers: {})
    API.new(base_url, headers: headers)
  end
end

