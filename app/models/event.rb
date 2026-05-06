class Event < ApplicationRecord
  belongs_to :host, class_name: "User"
  has_and_belongs_to_many :attendees,
    class_name: "User",
    join_table: "attendees_events",
    association_foreign_key: "attendee_id"
end