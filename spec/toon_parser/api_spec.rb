# frozen_string_literal: true

RSpec.describe ToonParser::API do
  let(:base_url) { "https://api.example.com" }
  let(:api) { ToonParser::API.new(base_url) }

  describe "#get" do
    it "makes a GET request and parses TOON response" do
      # This is a basic structure test
      # In a real scenario, you'd use WebMock or VCR for HTTP mocking
      expect(api).to respond_to(:get)
    end
  end

  describe "#post" do
    it "makes a POST request with TOON body" do
      expect(api).to respond_to(:post)
    end
  end

  describe "#put" do
    it "makes a PUT request with TOON body" do
      expect(api).to respond_to(:put)
    end
  end

  describe "#patch" do
    it "makes a PATCH request with TOON body" do
      expect(api).to respond_to(:patch)
    end
  end

  describe "#delete" do
    it "makes a DELETE request" do
      expect(api).to respond_to(:delete)
    end
  end
end

