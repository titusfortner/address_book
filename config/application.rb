require_relative "boot"

require "rails"
require "active_model/railtie"
require "active_job/railtie"
require "active_record/railtie"
require "action_controller/railtie"
require "action_mailer/railtie"
require "action_view/railtie"

Bundler.require(*Rails.groups)

module AddressBook
  class Application < Rails::Application
    config.load_defaults 8.1
    config.autoload_lib(ignore: %w[assets tasks])

    # Keep the original app's behavior and markup so existing test suites still pass.
    config.action_controller.default_protect_from_forgery = false
    config.action_view.default_enforce_utf8 = true
    config.action_view.remove_hidden_field_autocomplete = false
  end
end
