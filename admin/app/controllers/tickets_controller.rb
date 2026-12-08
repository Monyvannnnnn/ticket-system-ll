class TicketsController < ApplicationController
  before_action :set_event
  before_action :set_ticket, only: [:edit, :update, :destroy]

  def new
    @ticket = @event.tickets.build
  end

  def create
    @ticket = @event.tickets.build(ticket_params)
    if @ticket.save
      redirect_to @event, notice: "Ticket added successfully"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @ticket.update(ticket_params)
      redirect_to @event, notice: "Ticket updated successfully"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @ticket.destroy
    redirect_to @event, notice: "Ticket deleted"
  end

  private

  def set_event
    @event = Event.find(params[:event_id])
  end

  def set_ticket
    @ticket = @event.tickets.find(params[:id])
  end

  def ticket_params
    params.require(:ticket).permit(:name, :description, :price, :stock)
  end
end
