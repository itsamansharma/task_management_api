class TasksController < ApplicationController
  before_action :set_project, only: [:index, :create]
  before_action :set_task, only: [:show, :update, :destroy]

  # list all tasks
  def index
    if params[:project_id]
      @tasks = @project.tasks.kept
    else
      @tasks = Task.joins(:project).where(projects: { user_id: @current_user.id }).kept
    end

    @tasks = @tasks.filter_by_status(params[:status]) if params[:status].present?
    @tasks = @tasks.search_by_title(params[:search]) if params[:search].present?
    
    @tasks = @tasks.page(params[:page]) if defined?(Kaminari) && params[:page]

    render json: @tasks
  end

  # show specific task
  def show
    render json: @task
  end

  # create task
  def create
    @task = @project.tasks.build(task_params)

    if @task.save
      render json: @task, status: :created
    else
      render json: { error: @task.errors.full_messages.join(', ') }, status: :unprocessable_entity
    end
  end

  # update task
  def update
    if @task.update(task_params)
      render json: @task
    else
      render json: { error: @task.errors.full_messages.join(', ') }, status: :unprocessable_entity
    end
  end

  # delete task
  def destroy
    @task.discard
    head :no_content
  end

  private

  def set_project
    if params[:project_id]
      @project = @current_user.projects.find(params[:project_id])
    end
  end

  def set_task
    @task = Task.joins(:project).where(projects: { user_id: @current_user.id }).kept.find(params[:id])
  end

  #strong parameter for task
  def task_params
    params.require(:task).permit(:title, :description, :status, :due_date)
  end
end
