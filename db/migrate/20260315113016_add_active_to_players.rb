class AddActiveToPlayers < ActiveRecord::Migration[7.2]
  def change
    add_column :players, :active, :boolean
  end
end
