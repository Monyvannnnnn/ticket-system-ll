require "test_helper"

class TicketsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @event = events(:one)
    @ticket = tickets(:one)
  end

  test "should get new" do
    get new_event_ticket_url(@event)
    assert_response :success
  end

  test "should create ticket" do
    assert_difference("Ticket.count", 1) do
      post event_tickets_url(@event), params: {
        ticket: {
          name: "VIP",
          description: "Front row seat",
          price: 49.99,
          stock: 20
        }
      }
    end

    assert_redirected_to event_url(@event)
  end

  test "should get edit" do
    get edit_event_ticket_url(@event, @ticket)
    assert_response :success
  end

  test "should update ticket" do
    patch event_ticket_url(@event, @ticket), params: { ticket: { name: "Updated VIP" } }
    assert_redirected_to event_url(@event)
    assert_equal "Updated VIP", @ticket.reload.name
  end

  test "should destroy ticket" do
    assert_difference("Ticket.count", -1) do
      delete event_ticket_url(@event, @ticket)
    end

    assert_redirected_to event_url(@event)
  end
end
