class CreateTelephones < ActiveRecord::Migration[7.0]
  def change
    create_table :telephones do |t|
      t.string ,number, null: false #電話番号
      t.boolean ,mobile, null: false #携帯電話か否か

      t.timestamps
    end
  end
end
