class ApplicationController < ActionController::Base
  protect_from_forgery
  
  before_filter :set_current_user
  before_filter :authenticate, :except => :sign_in
  
  helper_method :current_user
  
  attr_reader :current_user
  
protected
  def authenticate
    if @current_user.nil?
      flash[:notice] = 'Please log in'
      redirect_to :controller => :site, :action => :sign_in
    end
  end
  
  def set_current_user
    @current_user = UserAccount.find_by_id(session[:user_id])
    AuditObserver.current_user = @current_user
  end
end
