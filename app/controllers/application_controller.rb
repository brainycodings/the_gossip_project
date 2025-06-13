class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern
  include SessionsHelper

   def authenticate_user
    unless current_user
      flash[:danger] = "Connectez-vous"
      redirect_to login_path
    end
  end
end
