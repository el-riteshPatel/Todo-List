class User < ApplicationRecord
  devise :database_authenticatable,
         :registerable,
         :recoverable,
         :rememberable,
         :validatable

  has_many :tasks, dependent: :destroy # owner of the tasks

  has_many :task_shares # tasks shared with other users
  has_many :shared_tasks, through: :task_shares, source: :task # tasks that are shared with this user
end
