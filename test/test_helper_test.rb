# frozen_string_literal: true

require "test_helper"
require "minitest/mock"

class TestHelperTest < ActiveSupport::TestCase
  test "browser teardown restores forgery protection when session reset fails" do
    original = ActionController::Base.allow_forgery_protection
    browser_test = JavascriptIntegrationTest.new("test_unused")
    browser_test.instance_variable_set(:@previous_forgery_protection, false)
    ActionController::Base.allow_forgery_protection = true

    Capybara.stub(:reset_sessions!, -> { raise "reset failed" }) do
      error = assert_raises(RuntimeError) { browser_test.send(:_run_teardown_callbacks) { } }
      assert_equal "reset failed", error.message
    end
    assert_not ActionController::Base.allow_forgery_protection
  ensure
    ActionController::Base.allow_forgery_protection = original
  end
end
