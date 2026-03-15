# Badminton League App

A simple Ruby on Rails application to manage a badminton league, track players, record matches, and view rankings.

## Features

- Add and manage players
- Record match results between players
- Track player rankings based on wins and losses
- Soft delete players (match history preserved even if the user is deleted)
- API endpoints for player data

## Setup

```bash
cd badminton_league_app
bundle install
rails db:create db:migrate
rails db:seed (optional)
rails server
Visit http://localhost:3000
bundle exec rspec spec (to run test cases)
```
## Usage

Home Page (Index)
- Displays leaderboard with players ranked by wins
- Shows recent matches with dates and winners
- Deleted players appear as "(deleted)" in match history

Players Page
- View list of all active players
- See each player's wins, losses, and total matches
- Click "Remove" to soft delete a player

Matches Page
- View complete match history
- Shows date, player names, and winner
- Deleted players appear as "(deleted)"

Add Player Page
- Form to add a new player to the league
- Only requires player name

New Match Page
- Form to record a match result
- Select Player 1, Player 2, and Winner from dropdowns
- Only active players appear in dropdowns