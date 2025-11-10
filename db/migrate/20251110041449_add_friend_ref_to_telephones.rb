class AddFriendRefToTelephones < ActiveRecord::Migration[7.0]
  def change
    add_reference :telephones, :friend, null: false, foreign_key: true
  end
end
