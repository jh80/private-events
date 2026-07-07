class Event < ApplicationRecord
  validates :date, presence: true
  validates :name, presence: true

  belongs_to :creator, class_name: "User"

  has_many :invitations, foreign_key: :event_invited_to_id, inverse_of: :event_invited_to, 
    dependent: :destroy
  has_many :invitees, through: :invitations
  accepts_nested_attributes_for :invitations

  has_many :event_attendings, foreign_key: :attended_event_id,
    dependent: :destroy
  has_many :attendees, through: :event_attendings

  scope :past, -> { where("date < ?", Date.current) }
  scope :future, -> { where("date >= ?", Date.current) }
  scope :no_date, -> { where(date: nil) }
end