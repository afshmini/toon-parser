# frozen_string_literal: true

RSpec.describe ToonParser do
  describe ".parse" do
    it "parses a simple array of objects" do
      toon = <<~TOON
        users[2]{id,name}:
          1,Alice
          2,Bob
      TOON

      result = ToonParser.parse(toon)
      expect(result).to eq({
        "users" => [
          { "id" => 1, "name" => "Alice" },
          { "id" => 2, "name" => "Bob" }
        ]
      })
    end

    it "parses nested objects" do
      toon = <<~TOON
        user:
          id: 1
          name: Alice
          profile:
            age: 30
            city: New York
      TOON

      result = ToonParser.parse(toon)
      expect(result).to eq({
        "user" => {
          "id" => 1,
          "name" => "Alice",
          "profile" => {
            "age" => 30,
            "city" => "New York"
          }
        }
      })
    end

    it "parses simple arrays" do
      toon = <<~TOON
        numbers[3]:
          1
          2
          3
      TOON

      result = ToonParser.parse(toon)
      expect(result).to eq({
        "numbers" => [1, 2, 3]
      })
    end

    it "parses boolean and null values" do
      toon = <<~TOON
        data:
          active: true
          deleted: false
          value: null
      TOON

      result = ToonParser.parse(toon)
      expect(result).to eq({
        "data" => {
          "active" => true,
          "deleted" => false,
          "value" => nil
        }
      })
    end

    it "parses floating point numbers" do
      toon = <<~TOON
        prices[2]:
          19.99
          29.50
      TOON

      result = ToonParser.parse(toon)
      expect(result).to eq({
        "prices" => [19.99, 29.50]
      })
    end
  end

  describe ".serialize" do
    it "serializes array of objects" do
      data = {
        "users" => [
          { "id" => 1, "name" => "Alice" },
          { "id" => 2, "name" => "Bob" }
        ]
      }

      result = ToonParser.serialize(data)
      expect(result).to include("users[2]{id,name}:")
      expect(result).to include("1,Alice")
      expect(result).to include("2,Bob")
    end

    it "serializes nested objects" do
      data = {
        "user" => {
          "id" => 1,
          "name" => "Alice",
          "profile" => {
            "age" => 30,
            "city" => "New York"
          }
        }
      }

      result = ToonParser.serialize(data)
      expect(result).to include("user:")
      expect(result).to include("id: 1")
      expect(result).to include("name: Alice")
    end

    it "serializes simple arrays" do
      data = { "numbers" => [1, 2, 3] }
      result = ToonParser.serialize(data)
      expect(result).to include("numbers[3]:")
      expect(result).to include("1")
      expect(result).to include("2")
      expect(result).to include("3")
    end

    it "serializes boolean and null values" do
      data = {
        "active" => true,
        "deleted" => false,
        "value" => nil
      }
      result = ToonParser.serialize(data)
      expect(result).to include("active: true")
      expect(result).to include("deleted: false")
      expect(result).to include("value: null")
    end
  end

  describe "round-trip conversion" do
    it "can parse and serialize back" do
      original = {
        "users" => [
          { "id" => 1, "name" => "Alice", "active" => true },
          { "id" => 2, "name" => "Bob", "active" => false }
        ]
      }

      serialized = ToonParser.serialize(original)
      parsed = ToonParser.parse(serialized)

      expect(parsed).to eq(original)
    end
  end

  describe ".parse_file" do
    it "parses a TOON file" do
      file_path = "/tmp/test_toon.txt"
      File.write(file_path, "users[1]{id,name}:\n  1,Alice")

      result = ToonParser.parse_file(file_path)
      expect(result).to eq({
        "users" => [{ "id" => 1, "name" => "Alice" }]
      })

      File.delete(file_path)
    end
  end

  describe ".serialize_to_file" do
    it "serializes to a TOON file" do
      file_path = "/tmp/test_output.txt"
      data = { "users" => [{ "id" => 1, "name" => "Alice" }] }

      ToonParser.serialize_to_file(data, file_path)
      content = File.read(file_path)

      expect(content).to include("users[1]{id,name}:")
      expect(content).to include("1,Alice")

      File.delete(file_path)
    end
  end
end

