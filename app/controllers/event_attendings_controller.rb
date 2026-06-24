class EventAttendingsController < ApplicationController
  before_action :authenticate_user!, only: [ :new, :create ]
  before_action only: [ :new ] do
    authorize_invitee_or_creator(params[:attended_event_id], "You are not authorized to attend this event")
  end
  def new
    @event_attending = EventAttending.new
    @event = Event.find(params[:attended_event_id])
    if @event.nil?
      flash[:alert] = "You need an event to attend, pick an event"
      redirect_to events_path
    end
  end

  def create
    @event_attending = current_user.event_attendings.build(event_attending_params)

    if @event_attending.save
      flash[:notice] = "You are going to #{Event.find(@event_attending.attended_event_id).name}"
      redirect_to events_path
    else
      flash[:alert] = "Attendance not saved."
      render :new, status: :unprocessable_entity
    end
  end

  private

  def event_attending_params
    params.expect(event_attending: [ :attended_event_id ])
  end
end
