class TaskSharesController < ApplicationController
  before_action :authenticate_user!

  def create
    task = current_user.tasks.find(params[:task_id])
    user = User.find_by(email: params[:email])

    if user
      task.task_shares.create(user: user)
      redirect_to root_path, notice: "Task shared successfully"
    else
      redirect_to root_path, alert: "User not found"
    end
  end
end
