class CreateCrickets < ActiveRecord::Migration[8.1]
  def change
    create_table :crickets do |t|
      t.string :player_name
      t.string :team_name
      t.string :address

      t.timestamps
    end
  end
end
