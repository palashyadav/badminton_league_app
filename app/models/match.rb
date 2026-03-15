class Match < ApplicationRecord
  belongs_to :player1, class_name: "Player", optional: true
  belongs_to :player2, class_name: "Player", optional: true
  belongs_to :winner, class_name: "Player", optional: true
  belongs_to :loser, class_name: "Player", optional: true
  
  validate :different_players, if: -> { player1_id && player2_id }
  validate :winner_is_playing, if: -> { winner_id && player1_id && player2_id }
  
  private
  
  def different_players
    if player1_id == player2_id
      errors.add(:base, "Player cannot play against themselves, Please select two different players")
    end
  end
  
  def winner_is_playing
    if winner_id && ![player1_id, player2_id].include?(winner_id)
      errors.add(:winner_id, "must be one of the players in the match")
    end
  end
end