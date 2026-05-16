class ProjectsController < ApplicationController
  before_action :set_project, only: [:show, :update, :destroy]

  # list all projects
  def index
    @projects = @current_user.projects.kept
    @projects = @projects.page(params[:page]) if defined?(Kaminari) && params[:page]
    render json: @projects
  end

  # show specific project
  def show
    render json: @project
  end

  # create new project
  def create
    @project = @current_user.projects.build(project_params)

    if @project.save
      render json: @project, status: :created
    else
      render json: { error: @project.errors.full_messages.join(', ') }, status: :unprocessable_entity
    end
  end

  # update project
  def update
    if @project.update(project_params)
      render json: @project
    else
      render json: { error: @project.errors.full_messages.join(', ') }, status: :unprocessable_entity
    end
  end

  # delete project
  def destroy
    @project.discard
    head :no_content
  end

  private

  def set_project
    @project = @current_user.projects.kept.find(params[:id])
  end

  #strong parameter for project
  def project_params
    params.require(:project).permit(:name, :description)
  end
end
