class TicketPurchaseService
  def initialize(ticket:, quantity:)
    @ticket = ticket
    @quantity = quantity.to_i
  end

  def call
    raise StandardError, "Quantity must be greater than 0" if @quantity <= 0

    ActiveRecord::Base.transaction do
      @ticket.lock!

      raise StandardError, "Not enough stock available" if @ticket.stock < @quantity

      @ticket.update!(stock: @ticket.stock - @quantity)

      Purchase.create!(
        ticket: @ticket,
        quantity: @quantity,
        total_price: @ticket.price * @quantity
      )
    end
  end
end
