class SubjectsController < ApplicationController
=begin
  TODO: Võib-olla saab teha alamkontrolleri, stiilis
  /subjects/enterprises/new
  /subjects/people/new
  ...
=end
  
  def index
    @people = Person.all(:order => 'last_name ASC, first_name ASC, birth_date ASC, id ASC')
    @enterprises = Enterprise.all(:order => 'full_name ASC, id ASC')
    
    respond_to do |format|
      format.html
    end
  end
  
  def new
    @subject = (params[:stid] || '1').eql?('1') ? Person.new : Enterprise.new
    
    respond_to do |format|
      format.html do
        if @subject.class.eql?(Person)
          render :new_person
        else
          render :new_enterprise
        end
      end
    end
  end
end
