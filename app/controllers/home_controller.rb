class HomeController < ApplicationController
  before_action :authenticate_user!

  def index
    @tasks = current_user.tasks
    @task = Task.new
    @shared_tasks = current_user.shared_tasks 
  end
end
