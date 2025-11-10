class Telephone < ApplicationRecord
    belongs_to :friend

    scope :mine, -> (friend_id){ where(friend_id: friend_id) }
end
