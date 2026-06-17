class InvitationsController < ApplicationController
  def new
    @invitation = Invitation.new
    @users = User.all
    if params[:event_invited_to_id].nil?
      flash[:alert] = "There is no event identified. Select an event and invite people through there."
      redirect_to user_show_path(current_user.id) and return
    end
    if Event.exists?(params[:event_invited_to_id])
      @event = Event.find(params[:event_invited_to_id])
    else
      flash[:alert] = "Event could not be found"
      redirect_to user_show_path(current_user.id)
    end
  end

  def create
    # Creating the instance using ids instead of association helper methods
    # so as not to make unnecessary calls to the database for the associated
    # instances

    @invitation = Invitation.new(invitation_params)

    if @invitation.save
      flash[:message] = "#{invitation_params[:invitee_id]} invited to event"
      redirect_to new_invitation_path(event_invited_to_id: invitation_params[:event_invited_to_id])
    else
      flash[:alert].now = "Something went wrong"
      render :new, status: :unprocessable_entity
    end
  end

  private

  def invitation_params
    params.expect(invitation: [ :invitee_id, :event_invited_to_id ])
  end
end