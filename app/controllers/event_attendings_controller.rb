class EventAttendingsController < ApplicationController
  before_action :authenticate_user!, only: [ :new, :create ]
  before_action only: [ :new, :create ] do
    unauth_msg = "You are not authorized to attend this event"
    attended_event_id = params[:attended_event_id] || event_attending_params[:attended_event_id]
    event = Event.find(attended_event_id)
    authorize_invitee_or_creator(attended_event_id, unauth_msg) unless event.public_status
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

  def destroy
    @event_attending = EventAttending.find(params[:id])
    event_id = @event_attending.attended_event.id
    event_name = @event_attending.attended_event.name
    @event_attending.destroy
    flash[:notice] = "You are not attending #{event_name}"
    redirect_to event_path(event_id)
  end

  private

  def event_attending_params
    params.expect(event_attending: [ :attended_event_id ])
  end
end
