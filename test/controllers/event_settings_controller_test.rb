require "test_helper"

class EventSettingsControllerTest < ActionDispatch::IntegrationTest
  test "should get update" do
    get event_settings_update_url
    assert_response :success
  end
end
