module Admin
  class TeamsController < BaseController
    before_action :set_team, only: %i[ edit update destroy ]

    def index
      @teams = Team.alphabetical
    end

    def new
      @team = Team.new
    end

    def create
      @team = Team.new(team_params)

      if @team.save
        redirect_to edit_admin_team_path(@team), notice: "Team saved."
      else
        render :new, status: :unprocessable_entity
      end
    end

    def edit
    end

    def update
      if @team.update(team_params)
        redirect_to edit_admin_team_path(@team), notice: "Team saved."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @team.destroy!
      redirect_to admin_teams_path, notice: "Team deleted.", status: :see_other
    end

    private
      def set_team
        @team = Team.find_by!(slug: params[:id])
      end

      def team_params
        params.require(:team).permit(
          :name, :image, :image_url, :remove_image, :story, :published,
          driver_ids: [], car_ids: []
        )
      end
  end
end
