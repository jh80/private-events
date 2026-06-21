class Invitation < ApplicationRecord
  belongs_to :event_invited_to, class_name: "Event", inverse_of: :invitations
  belongs_to :invitee, class_name: "User"
end
