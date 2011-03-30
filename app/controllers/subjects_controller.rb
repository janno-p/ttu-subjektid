class SubjectsController < ApplicationController
  def index
    @people = Person.all(:order => 'last_name ASC, first_name ASC, birth_date ASC, id ASC')
    @enterprises = Enterprise.all(:order => 'full_name ASC, id ASC')
    
    respond_to do |format|
      format.html
    end
  end
  
  def new
    subject_type = get_subject_type(params[:stid])
    if subject_type.nil?
      redirect_to :action => :index
      return
    end
    
    @subject = subject_type.new
    
    respond_to do |format|
      format.html do
        render "new_#{@subject.class.name.downcase}"
      end
    end
  end
  
private

  def get_subject_type(subject_type_id)
    case subject_type_id.to_i
    when SubjectType::ENTERPRISE
      return Enterprise
    when SubjectType::EMPLOYEE
      return Employee
    when SubjectType::PERSON
      return Person
    end
  end
end
