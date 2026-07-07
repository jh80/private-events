class AddUniqueIndexToEventAttendings < ActiveRecord::Migration[8.1]
  def change
    add_index :event_attendings, [:attended_event_id, :attendee_id], unique: true
  end
end
