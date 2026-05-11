class FollowsController < ApplicationController
  before_action :authenticate_user!

  def create
    current_user.follows.create(followed_id: params[:followed_id])
    redirect_to users_path
  end

  def destroy
    follow = current_user.follows.find_by(followed_id: params[:followed_id])
    follow.destroy
    redirect_to users_path
  end
end
