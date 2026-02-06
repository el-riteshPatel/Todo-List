class TasksController < ApplicationController
  before_action :authenticate_user! # Ensure user is logged in before accessing any action

  def create
    @task = current_user.tasks.create(task_params)
    redirect_to root_path # Redirect back to the home page after creating the task
  end

  def update
    @task = current_user.tasks.find(params[:id]) 
    @task.update(task_params) # Update the task with the new parameters
    redirect_to root_path
  end

  def destroy
    @task = current_user.tasks.find(params[:id])
    @task.destroy
    redirect_to root_path
  end

  private
  def task_params
    params.require(:task).permit(:content) 
  end 
end
