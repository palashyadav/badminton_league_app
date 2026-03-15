class HomeController < ApplicationController
  def index
    @players = Player.all
    @recent_matches = Match.includes(:player1, :player2, :winner).last(5).reverse
  end
end