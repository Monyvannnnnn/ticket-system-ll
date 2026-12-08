require "test_helper"

class EventsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get events_url
    assert_response :success
    assert_match "Concert", response.body
  end

  test "should get show" do
    get event_url(events(:one))
    assert_response :success
    assert_match "General Admission", response.body
  end
end
