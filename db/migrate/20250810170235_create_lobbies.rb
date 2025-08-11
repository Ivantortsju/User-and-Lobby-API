class CreateLobbies < ActiveRecord::Migration[7.2]
  def change
    create_table :lobbies do |t|
      t.integer :host_id
      t.string :lobby_name

      t.timestamps
    end
  end
end
