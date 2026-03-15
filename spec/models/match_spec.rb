require 'rails_helper'

RSpec.describe Match, type: :model do
  describe 'associations' do
    it 'belongs to player1' do
      association = Match.reflect_on_association(:player1)
      expect(association.class_name).to eq('Player')
      expect(association.options[:optional]).to eq(true)
    end

    it 'belongs to player2' do
      association = Match.reflect_on_association(:player2)
      expect(association.class_name).to eq('Player')
      expect(association.options[:optional]).to eq(true)
    end

    it 'belongs to winner' do
      association = Match.reflect_on_association(:winner)
      expect(association.class_name).to eq('Player')
      expect(association.options[:optional]).to eq(true)
    end

    it 'belongs to loser' do
      association = Match.reflect_on_association(:loser)
      expect(association.class_name).to eq('Player')
      expect(association.options[:optional]).to eq(true)
    end
  end

  describe 'validations' do
    let(:player1) { Player.create(name: 'Player 1') }
    let(:player2) { Player.create(name: 'Player 2') }

    it 'is valid with different players' do
      match = Match.new(
        player1: player1,
        player2: player2,
        winner: player1,
        loser: player2
      )
      expect(match).to be_valid
    end

    it 'is invalid with same player' do
      match = Match.new(
        player1: player1,
        player2: player1,
        winner: player1,
        loser: player1
      )
      expect(match).not_to be_valid
      expect(match.errors[:base]).to include('Player cannot play against themselves, Please select two different players')
    end

    it 'is invalid with winner not in match' do
      other_player = Player.create(name: 'Other')
      match = Match.new(
        player1: player1,
        player2: player2,
        winner: other_player,
        loser: player2
      )
      expect(match).not_to be_valid
      expect(match.errors[:winner_id]).to include('must be one of the players in the match')
    end

    it 'skips validations when players are nil' do
      match = Match.new(
        player1: nil,
        player2: nil,
        winner: nil,
        loser: nil
      )
      expect(match).to be_valid
    end
  end

  describe 'callbacks' do
    it 'does not automatically set loser' do
      player1 = Player.create(name: 'Player 1')
      player2 = Player.create(name: 'Player 2')
      
      match = Match.create(
        player1: player1,
        player2: player2,
        winner: player1,
        loser: player2
      )
      
      expect(match.loser).to eq(player2)
    end
  end
end