class Telephone < ApplicationRecord
    belong_to :person, class_name: "Friend", foreign_key: "friend_id"
end
