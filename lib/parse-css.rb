# frozen_string_literal: true

require "mini_racer"

module ParseCSS
  class << self
    def parse(source)
      context.call("parseAStylesheetsContents", source)
    end

    private

    def context
      @context ||= MiniRacer::Context.new.tap do |context|
        context.eval(File.read(File.join(vendor_dir, "parse-css.js")))
      end
    end

    def vendor_dir
      @vendor_dir ||= File.join(__dir__, "..", "vendor")
    end
  end
end
