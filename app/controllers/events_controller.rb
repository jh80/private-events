class EventsController < ApplicationController
  before_action :authenticate_user!, only: [ :new, :create, :show, :edit, :update, :destroy ]
  before_action only: [ :edit, :update, :destroy ] do
    authorize_creator(params[:id], "You are not authorized for this action")
  end

  before_action :set_event, only: [ :show, :edit, :update, :destroy ]
  before_action only: [ :show ] do
    authorize_invitee_or_creator(params[:id]) unless @event.public_status
  end

  def index
    @events = Event.all
    @events_past = Event.past
    @events_future = Event.future
    @events_no_date = Event.no_date
  end

  def new
    @event = Event.new
    @users = User.all
  end

  def create
    @event = current_user.events.build(event_params)

    if @event.save
      flash[:alert] = "The event has been saved. The invite list is #{@event.invitations.count}"
      redirect_to events_path
    else
      @users = User.all
      render :new, status: :unprocessable_entity
    end
  end

  def show
  end

  def destroy
    @event.destroy
    redirect_to events_path
  end

  def edit
    @users = User.all
  end

  def update
    if @event.update(event_params)
      redirect_to @event
    else
      @users = User.all
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_event
    @event = Event.find(params[:id])
  end

  def event_params
    params.expect(event: [ :date, :location, :name, invitee_ids: [] ])
  end
end
