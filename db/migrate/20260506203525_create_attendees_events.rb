class CreateAttendeeEvent < ActiveRecord::Migration[8.1]
  def change
    create_table :attendees_events, id: false do |t|
      t.belongs_to :attendee, class_name: "User"
      t.belongs_to :event

      t.timestamps
    end
  end
end
