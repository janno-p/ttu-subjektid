class SiteController < ApplicationController
  def sign_in
    puts current_user.nil? ? "yes" : "no"
    
    return redirect_to(root_url) unless current_user.nil?
    return unless request.post?
    
    user = UserAccount.authenticate!(params[:username], params[:password])
    if user.nil?
      flash.now[:notice] = "Invalid username/password combination"
    else
      session[:user_id] = user.id
      redirect_to root_url      
    end
  end

  def sign_out
    session[:user_id] = nil
    flash[:notice] = 'Logged out'
    redirect_to :action => :sign_in
  end
  
  def index
  end
end
