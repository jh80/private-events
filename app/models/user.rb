class User < ApplicationRecord
  has_and_belongs_to_many :events,
    join_table: "attendees_events",
    foreign_key: "attendee_id"
end
