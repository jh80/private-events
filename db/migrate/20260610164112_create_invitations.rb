class CreateInvitations < ActiveRecord::Migration[8.1]
  def change
    create_table :invitations do |t|
      t.belongs_to :event_invited_to, null: false, foreign_key: { to_table: :events }
      t.belongs_to :invitee, null: false, foreign_key: { to_table: :users }

      t.timestamps
    end
  end
end
