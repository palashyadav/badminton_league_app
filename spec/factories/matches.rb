FactoryBot.define do
  factory :match do
    association :player1, factory: :player
    association :player2, factory: :player
    association :winner, factory: :player
    association :loser, factory: :player
    
    after(:build) do |match|
      match.loser = if match.winner == match.player1
                     match.player2
                   else
                     match.player1
                   end
    end
  end
end