class CreateEventAttendings < ActiveRecord::Migration[8.1]
  def change
    create_table :event_attendings do |t|
      t.belongs_to :attended_event, foreign_key: { to_table: :events }, null: false
      t.belongs_to :attendee, foreign_key: { to_table: :users }, null: false
      t.timestamps
    end
  end
end
