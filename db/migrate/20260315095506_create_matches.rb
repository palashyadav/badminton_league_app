class CreateMatches < ActiveRecord::Migration[6.0]
  def change
    create_table :matches do |t|
      t.integer :player1_id
      t.integer :player2_id
      t.integer :winner_id
      t.integer :loser_id
      t.timestamps
    end
    
    add_index :matches, :player1_id
    add_index :matches, :player2_id
    add_index :matches, :winner_id
    add_index :matches, :loser_id
  end
end