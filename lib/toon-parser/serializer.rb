# frozen_string_literal: true

module ToonParser
  # Serializer for converting Ruby objects to TOON format
  class Serializer
    def initialize(indent: 2)
      @indent_size = indent
    end

    # Serialize Ruby objects into TOON format
    #
    # @param data [Hash, Array] Ruby object to serialize
    # @return [String] TOON formatted string
    def serialize(data)
      serialize_value(data, 0)
    end

    private

    def serialize_value(value, level)
      case value
      when Hash
        serialize_hash(value, level)
      when Array
        serialize_array(value, level)
      else
        serialize_primitive(value)
      end
    end

    def serialize_hash(hash, level)
      result = []
      indent = " " * (level * @indent_size)

      hash.each do |key, value|
        key_str = key.to_s

        case value
        when Array
          if array_of_objects?(value)
            # Array of objects with schema
            schema = detect_schema(value)
            result << "#{indent}#{key_str}[#{value.size}]{#{schema.join(',')}}:"
            value.each do |item|
              row = serialize_object_row(item, schema)
              result << "#{indent}  #{row}"
            end
          else
            # Simple array
            result << "#{indent}#{key_str}[#{value.size}]:"
            value.each do |item|
              item_str = serialize_primitive(item)
              result << "#{indent}  #{item_str}"
            end
          end
        when Hash
          result << "#{indent}#{key_str}:"
          result << serialize_hash(value, level + 1)
        else
          value_str = serialize_primitive(value)
          result << "#{indent}#{key_str}: #{value_str}"
        end
      end

      result.join("\n")
    end

    def serialize_array(array, level)
      result = []
      indent = " " * (level * @indent_size)

      if array_of_objects?(array)
        # Array of objects with schema
        schema = detect_schema(array)
        result << "#{indent}[#{array.size}]{#{schema.join(',')}}:"
        array.each do |item|
          row = serialize_object_row(item, schema)
          result << "#{indent}  #{row}"
        end
      else
        # Simple array
        result << "#{indent}[#{array.size}]:"
        array.each do |item|
          item_str = serialize_primitive(item)
          result << "#{indent}  #{item_str}"
        end
      end

      result.join("\n")
    end

    def array_of_objects?(array)
      return false unless array.is_a?(Array) && !array.empty?

      array.all? { |item| item.is_a?(Hash) }
    end

    def detect_schema(array)
      return [] if array.empty?

      # Get all unique keys from all objects
      all_keys = array.flat_map(&:keys).uniq.map(&:to_s)
      all_keys.sort
    end

    def serialize_object_row(obj, schema)
      values = schema.map do |key|
        value = obj[key.to_sym] || obj[key]
        serialize_primitive(value)
      end
      values.join(",")
    end

    def serialize_primitive(value)
      case value
      when nil
        "null"
      when true
        "true"
      when false
        "false"
      when Integer, Float
        value.to_s
      when String
        # Quote if contains special characters or spaces
        if value.match?(/[,\s:\[\]{}]/) || value.empty?
          "\"#{value.gsub('"', '\\"')}\""
        else
          value
        end
      else
        value.to_s
      end
    end
  end
end

