require "test_helper"

class PurchasesControllerTest < ActionDispatch::IntegrationTest
  test "should purchase ticket and decrement stock" do
    ticket = tickets(:one)

    assert_difference("Purchase.count", 1) do
      post purchases_url, params: { ticket_id: ticket.id, quantity: 2 }
    end

    assert_redirected_to event_url(ticket.event)
    assert_equal 98, ticket.reload.stock
    assert_equal BigDecimal("19.98"), Purchase.last.total_price
  end

  test "should reject purchase exceeding stock" do
    ticket = tickets(:one)

    assert_no_difference("Purchase.count") do
      post purchases_url, params: { ticket_id: ticket.id, quantity: 999 }
    end

    assert_redirected_to event_url(ticket.event)
    assert_equal 100, ticket.reload.stock
  end
end
