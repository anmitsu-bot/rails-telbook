class Friend < ApplicationRecord
    #has_many :telephones, dependent: :destroy

    validates :name, presence: true,
    length: {minimum: 1, maximum: 10, allow_blank: true}
end
