class EventAttendingsController < ApplicationController
  before_action :authenticate_user!, only: [ :new, :create ]
  before_action only: [ :new ] do
    authorize_invitee_or_creator(params[:attended_event_id], "You are not authorized to attend this event")
  end
  def new
    @event_attending = EventAttending.new(attended_event_id: params[:attended_event_id])
    if params[:attended_event_id].nil?
      flash[:alert] = "You need an event to attend, pick an event"
      redirect_to events_path
    end
  end

  def create
    @event_attending = current_user.event_attendings.build(event_attending_params)

    if @event_attending.save
      flash[:notice] = "You are going to #{@event_attending.attended_event.name}"
      redirect_to @event_attending.attended_event
    else
      flash[:alert] = @event_attending.errors.full_messages.join(", ")
      redirect_to @event_attending.attended_event
    end
  end

  private

  def event_attending_params
    params.expect(event_attending: [ :attended_event_id ])
  end

  def flash_error_messages(event_attending)
    messages = ""
    event_attending.errors.full_messages.each
  end
end
