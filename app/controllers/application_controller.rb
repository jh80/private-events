class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes

  private
    def authorize_creator(event_id, message)
      if event_id.nil?
        flash[:alert] = "Event could not be identified"
        redirect_to(root_path) and return
      end
      event = Event.find(event_id)
      if current_user.id == event.creator_id
      else
        flash[:alert] = message
        redirect_back(fallback_location: root_path)
      end
    end
end
