class MatchesController < ApplicationController
  def index
    @matches = Match.all.order(created_at: :desc)
  end

  def new
    @match = Match.new
    @players = Player.where(active: true).order(:name)
  end

  def create
    @match = Match.new(match_params)
    
    if @match.winner_id.present?
      @match.loser_id = if @match.winner_id == @match.player1_id
        @match.player2_id
      else
        @match.player1_id
      end
    end
    
    if @match.save
      redirect_to matches_path, notice: "Match saved"
    else
      @players = Player.where(active: true).order(:name)
      render :new
    end
  end

  private

  def match_params
    params.require(:match).permit(:player1_id, :player2_id, :winner_id)
  end
end