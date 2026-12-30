ENV['BUNDLE_GEMFILE'] ||= File.expand_path('../../Gemfile', __FILE__)

require "bundler/setup"
require "bigdecimal"
unless BigDecimal.respond_to?(:new)
  def BigDecimal.new(*args)
    BigDecimal(*args)
  end
end
