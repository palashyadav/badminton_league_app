require 'rails_helper'

RSpec.describe Player, type: :model do
  describe 'validations' do
    it 'requires a name' do
      player = Player.new(name: nil)
      expect(player).not_to be_valid
      expect(player.errors[:name]).to include("can't be blank")
    end

    it 'is valid with a name' do
      player = Player.new(name: 'John')
      expect(player).to be_valid
    end
  end

  describe 'associations' do
    it 'has many won matches' do
      association = Player.reflect_on_association(:won_matches)
      expect(association.class_name).to eq('Match')
      expect(association.foreign_key).to eq('winner_id')
    end

    it 'has many lost matches' do
      association = Player.reflect_on_association(:lost_matches)
      expect(association.class_name).to eq('Match')
      expect(association.foreign_key).to eq('loser_id')
    end

    it 'has many matches as player1' do
      association = Player.reflect_on_association(:matches_as_player1)
      expect(association.class_name).to eq('Match')
      expect(association.foreign_key).to eq('player1_id')
    end

    it 'has many matches as player2' do
      association = Player.reflect_on_association(:matches_as_player2)
      expect(association.class_name).to eq('Match')
      expect(association.foreign_key).to eq('player2_id')
    end
  end

  describe 'scopes' do
    it 'returns only active players' do
      player1 = Player.create(name: 'Active1', active: true)
      player2 = Player.create(name: 'Active2', active: true)
      player3 = Player.create(name: 'Inactive', active: false)
      
      expect(Player.active.count).to eq(2)
      expect(Player.active).to include(player1, player2)
      expect(Player.active).not_to include(player3)
    end
  end

  describe '#wins' do
    it 'returns correct win count' do
      player = Player.create(name: 'Test')
      other_player = Player.create(name: 'Other')
      
      Match.create(player1: player, player2: other_player, winner: player, loser: other_player)
      Match.create(player1: player, player2: other_player, winner: player, loser: other_player)
      Match.create(player1: other_player, player2: player, winner: other_player, loser: player)
      
      expect(player.wins).to eq(2)
    end
  end

  describe '#losses' do
    it 'returns correct loss count' do
      player = Player.create(name: 'Test')
      other_player = Player.create(name: 'Other')
      
      Match.create(player1: player, player2: other_player, winner: other_player, loser: player)
      Match.create(player1: player, player2: other_player, winner: other_player, loser: player)
      Match.create(player1: player, player2: other_player, winner: player, loser: other_player)
      
      expect(player.losses).to eq(2)
    end
  end

  describe '#matches_played' do
    it 'returns total matches played' do
      player = Player.create(name: 'Test')
      other_player = Player.create(name: 'Other')
      
      Match.create(player1: player, player2: other_player, winner: player, loser: other_player)
      Match.create(player2: player, player1: other_player, winner: other_player, loser: player)
      
      expect(player.matches_played).to eq(2)
    end
  end
end