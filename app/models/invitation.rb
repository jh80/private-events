class Invitation < ApplicationRecord
  belongs_to :event_invited_to, class_name: "Event", inverse_of: :invitations
  belongs_to :invitee, class_name: "User"

  validates :invitee_id, uniqueness: { scope: :event_invited_to_id, message: "This person is already invited to this event" }
end
