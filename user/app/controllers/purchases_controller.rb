class PurchasesController < ApplicationController
  def create
    ticket = Ticket.find(params[:ticket_id])

    TicketPurchaseService.new(
      ticket: ticket,
      quantity: params[:quantity]
    ).call

    redirect_to event_path(ticket.event), notice: "Ticket purchased successfully!"
  rescue StandardError => e
    redirect_to event_path(ticket.event), alert: e.message
  end
end
