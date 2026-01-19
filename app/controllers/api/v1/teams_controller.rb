class Api::V1::TeamsController < ApplicationController

#for exxception handling

  #rescue_from ActiveRecord::RecordNotFound, with: :record_not_found

    def index
        teams = Team.all
        render json: teams
    end

    def show
        team = Team.find(params[:id])
        render json: team
    end

    def create
        team = Team.new(team_params)
       if team.save
         render json: team, status: :created
       else
        render json: {errors: team.errors}, status: :unprocessable_entity
       end
    end

    def update
        team = Team.find(params[:id])
        team.update(team_params)
        render json: team
    end

    def destroy
        team = Team.find(params[:id])
        team.destroy
        render json: {message: "team deleted successfully"}
    end

    private

    # def set_team
    #     team = Team.find(params[:id])
    # rescue ActiveRecord::RecordNotFound => error
    #     render json: {message: error.message, status: 'failed'}
    # end
     def record_not_found
    render json: { error: "Team not found" }, status: :not_found
  end
    def team_params
        params.require(:team).permit(:player_name, :team_name, :players, :address)
    end
end
        
