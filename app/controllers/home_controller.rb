class HomeController < ApplicationController
  def index
    @user = current_user
    @gossips = Gossip.all
    @cities = City.all

    @top_users = User
    .select('users.*, COUNT(gossips.id) AS gossips_count')
    .joins(:gossips)
    .group('users.id')
    .order('gossips_count DESC')
    .limit(5)
    @user_is_top_contributor = @top_users.include?(@user)
  end
end
