class PlayersController < ApplicationController
  def index
    @players = Player.where(active: true).order(created_at: :desc)
  end

  def new
    @player = Player.new
  end

  def create
    @player = Player.new(player_params.merge(active: true))
    
    if @player.save
      redirect_to players_path, notice: "Player added"
    else
      render :new
    end
  end

  def destroy
    @player = Player.find(params[:id])
    @player.update(active: false)
    redirect_to players_path, notice: "Player removed"
  end

  private

  def player_params
    params.require(:player).permit(:name)
  end
end