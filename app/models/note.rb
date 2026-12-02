class Note < ApplicationRecord
  belongs_to :user
  has_many :comments, dependent: :destroy

  validates :title, presence: true

  scope :visible_to_all, -> { where(public: true) }
end
