class EventsController < ApplicationController
  def index
    @events = Event.all.order(event_date: :asc)
  end

  def show
    @event = Event.find(params[:id])
    @tickets = @event.tickets
  end
end
