class EventSettingsController < ApplicationController
  before_action only: [ :update ] do
    authorize_creator(params[:id], "You are not authorized for this action")
  end
  def update
    @event = Event.find(params[:id])
    if @event.update(event_setting_params)
      flash[:notice] = "Public status updated"
      redirect_to @event
    else
      flash.now[:alert] = "Public status was not updated"
      render @event, status: :unprocessable_entity
    end
  end

  private

  def event_setting_params
    params.expect(event: [ :public_status ])
  end
end
