# frozen_string_literal: true

require 'test_helper'

class BrowserSessionResetTest < JavascriptIntegrationTest
  test 'reset clears cookies and browser storage' do
    visit root_path
    page.execute_script("document.cookie = 'reset_test=present'")
    page.execute_script("localStorage.setItem('reset_test', 'present')")
    page.execute_script("sessionStorage.setItem('reset_test', 'present')")

    Capybara.reset_sessions!
    visit root_path

    assert_nil page.evaluate_script("localStorage.getItem('reset_test')")
    assert_nil page.evaluate_script("sessionStorage.getItem('reset_test')")
    assert_no_match(/reset_test=/, page.evaluate_script('document.cookie'))
  end
end
