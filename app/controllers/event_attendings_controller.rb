class EventAttendingsController < ApplicationController
  def new
    @event_attending = EventAttending.new
  end

  def create
    @event_attending = current_user.attended_events.build(event_attending_params)

    if @event_attending.save
      redirect_to events_path
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def event_attending_params
    params.expect(event_attending: [ :attended_event_id ])
  end
end
