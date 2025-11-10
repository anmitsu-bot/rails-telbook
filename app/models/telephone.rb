class Telephone < ApplicationRecord
    belongs_to :friend

    scope :mine, -> (friend_id){ where(friend_id: friend_id) }
    
    validates :number, presence: true,
    format: { with: /[0-9()-]*/, allow_blank: true},
    length: {minimum: 8, maximum: 20, allow_blank: true },
    uniqueness: { case_sensitive: false }
end
