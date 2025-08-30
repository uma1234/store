class CreateSubscribers < ActiveRecord::Migration[7.1]
  def change
    create_table :subscribers do |t|
      t.string :email
      t.references :product, null: false, foreign_key: true
      t.string :token

      t.timestamps
    end
  end
end
