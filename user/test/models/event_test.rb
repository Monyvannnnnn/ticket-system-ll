require "test_helper"

class EventTest < ActiveSupport::TestCase
  test "Event.all returns events and includes associated tickets" do
    events = Event.all.to_a
    assert_equal 2, events.size
    assert_includes events, events(:one)
    assert_equal [ tickets(:one) ], events(:one).tickets.to_a
  end
end
