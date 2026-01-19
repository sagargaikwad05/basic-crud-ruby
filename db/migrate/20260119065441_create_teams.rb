class CreateTeams < ActiveRecord::Migration[8.1]
  def change
    create_table :teams do |t|
      t.string :player_name
      t.string :team_name
      t.integer :players
      t.string :address

      t.timestamps
    end
  end
end
