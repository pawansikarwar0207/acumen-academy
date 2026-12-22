class Announcement < ApplicationRecord

  KINDS = %w[news event].freeze

  validates :kind, inclusion: { in: KINDS }
  validates :title, presence: true, length: { maximum: 160 }
  validates :body, presence: true, length: { maximum: 10000 }
  validates :event_date, presence: true, if: -> { kind == "event" }
  
  scope :published, -> { where(published: true) }
  scope :news, -> { where(kind: "news") }
  scope :events, -> { where(kind: "event") }
end
