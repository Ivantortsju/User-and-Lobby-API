class CreateLobbyMemberships < ActiveRecord::Migration[7.2]
  def change
    create_table :lobby_memberships do |t|
      t.integer :user_id
      t.integer :lobby_id

      t.timestamps
    end
  end
end
