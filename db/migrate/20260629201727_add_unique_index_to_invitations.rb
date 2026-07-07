class AddUniqueIndexToInvitations < ActiveRecord::Migration[8.1]
  def change
    add_index :invitations, [:event_invited_to_id, :invitee_id], unique: true
  end
end
