# frozen_string_literal: true

# shortcut: only the current origin's storage is cleared, remove when Capybara releases its Chrome 158 fix.
module CapybaraChromeReset
  def reset!
    @reset_origin = Addressable::URI.parse(current_url)&.origin if @browser
    super
  ensure
    @reset_origin = nil
  end

  private

  def execute_cdp(command, params = {})
    super
  rescue Selenium::WebDriver::Error::InvalidArgumentError => e
    raise unless command == "Storage.clearDataForOrigin" && params[:origin] == "*" &&
                 e.message.include?("* is not a valid URL")

    super("Network.clearBrowserCookies")
    return unless @reset_origin.to_s.start_with?("http") && clear_all_storage?

    super(command, { origin: @reset_origin, storageTypes: "local_storage" })
  end
end

Capybara::Selenium::Driver::ChromeDriver.prepend(CapybaraChromeReset)
