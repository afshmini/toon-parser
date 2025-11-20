# frozen_string_literal: true

# These tests require Rails to be available
# They will be skipped if Rails is not installed

RSpec.describe "Rails Integration", skip: !defined?(Rails) do
  describe "MIME type registration" do
    it "registers the TOON MIME type" do
      expect(Mime[:toon]).to be_present
      expect(Mime[:toon].to_s).to eq("application/toon")
    end
  end

  describe "ControllerHelpers" do
    let(:controller_class) do
      Class.new do
        include ToonParser::ControllerHelpers

        attr_accessor :request, :response

        def initialize
          @request = double("Request", content_type: "application/toon", body: double("Body", read: "users[1]{id,name}:\n  1,Alice"))
          @response = double("Response", body: nil, content_type: nil)
        end

        def render(options = {})
          @render_options = options
        end

        attr_reader :render_options
      end
    end

    let(:controller) { controller_class.new }

    describe "#parse_toon_request" do
      it "parses TOON request body" do
        result = controller.parse_toon_request
        expect(result).to eq({ "users" => [{ "id" => 1, "name" => "Alice" }] })
      end

      it "returns empty hash if content type is not TOON" do
        controller.request = double("Request", content_type: "application/json")
        expect(controller.parse_toon_request).to eq({})
      end
    end

    describe "#render_toon" do
      it "renders TOON format" do
        data = { "users" => [{ "id" => 1, "name" => "Alice" }] }
        controller.render_toon(data)
        expect(controller.render_options[:toon]).to eq(data)
      end
    end
  end
end

