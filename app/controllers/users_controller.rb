class UsersController < ApplicationController
  before_action :authenticate_user!
  before_action :only_current_user

  def show
    @user = current_user
  end
  private

  def only_current_user
    unless current_user == User.find(params[:id])
     redirect_to root_path, alert: "Accès non autorisé 😠"
    end
  end
 end