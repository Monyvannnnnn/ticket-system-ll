require "test_helper"

class EventsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @event = events(:one)
  end

  test "should get index" do
    get events_url
    assert_response :success
  end

  test "should get show" do
    get event_url(@event)
    assert_response :success
  end

  test "should get new" do
    get new_event_url
    assert_response :success
  end

  test "should create event" do
    assert_difference("Event.count", 1) do
      post events_url, params: {
        event: {
          title: "New Event",
          description: "Event description",
          event_date: Time.current,
          location: "Main Hall"
        }
      }
    end

    assert_redirected_to event_url(Event.last)
  end

  test "should get edit" do
    get edit_event_url(@event)
    assert_response :success
  end

  test "should update event" do
    patch event_url(@event), params: { event: { title: "Updated Event" } }
    assert_redirected_to event_url(@event)
    assert_equal "Updated Event", @event.reload.title
  end

  test "should destroy event" do
    assert_difference("Event.count", -1) do
      delete event_url(@event)
    end

    assert_redirected_to events_url
  end
end
