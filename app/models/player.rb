class Player < ApplicationRecord
  has_many :won_matches, class_name: "Match", foreign_key: "winner_id"
  has_many :lost_matches, class_name: "Match", foreign_key: "loser_id"
  has_many :matches_as_player1, class_name: "Match", foreign_key: "player1_id"
  has_many :matches_as_player2, class_name: "Match", foreign_key: "player2_id"
  
  validates :name, presence: true
  scope :active, -> { where(active: true) }
  scope :deleted, -> { where(active: false) }
  
  def wins
    won_matches.count
  end
  
  def losses
    lost_matches.count
  end
  
  def matches_played
    matches_as_player1.count + matches_as_player2.count
  end
  
  def deactivate!
    update(active: false)
  end
end