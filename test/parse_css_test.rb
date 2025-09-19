# frozen_string_literal: true

require "test_helper"

class ParseCSSTest < Minitest::Test
  def test_parse
    assert_equal(
      ParseCSS.parse("body { color: red; }"), [{
        "type" => "QUALIFIED-RULE",
        "prelude" => [{
          "type" => "IDENT",
          "value" => "body"
        }, {
          "type" => "WHITESPACE"
        }],

        "declarations" => [{
          "type" => "DECLARATION",
          "name" => "color",
          "value" => [{
            "type" => "IDENT",
            "value" => "red"
          }],

          "important" => false
        }],

        "rules" => []
      }]
    )
  end
end
