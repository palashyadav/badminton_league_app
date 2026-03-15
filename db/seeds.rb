# Clear existing matches only (keep players)
puts "Clearing existing matches..."
Match.destroy_all

# Adding some players with active status
puts "Finding/creating players..."
players = ["Palash", "Tarun", "Ravi", "Nishant", "Amit"]

players.each do |name|
  player = Player.find_or_create_by(name: name) do |p|
    p.active = true
  end
  # If player already existed but was inactive(deleted), reactivate them
  if player.persisted? && !player.active
    player.update(active: true)
    puts "  Reactivated: #{player.name}"
  else
    puts "  #{player.persisted? ? 'Found' : 'Created'}: #{player.name} (active)"
  end
end

# Adding some matches
puts "Creating matches..."
if Player.count >= 2
  all_players = Player.all.to_a
  5.times do |i|
    p1, p2 = all_players.sample(2)
    winner = [p1, p2].sample
    loser = winner == p1 ? p2 : p1
    
    match = Match.create(
      player1: p1,
      player2: p2,
      winner: winner,
      loser: loser
    )
    
    if match.persisted?
      puts "  Match #{i+1}: #{p1.name} vs #{p2.name} - Winner: #{winner.name}"
    else
      puts "  Failed: #{match.errors.full_messages.join(', ')}"
    end
  end
else
  puts "  Not enough players to create matches"
end