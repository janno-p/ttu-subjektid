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
    @enterprises = Enterprise.all(:order => 'name ASC') if @subject.is_a?(Employee)
    
    respond_to do |format|
      format.html
    end
  end
  
  def create
    puts params[:stid]
    type = get_subject_type(params['stid'])
    puts "#{params[:stid]} #{type}"
    #if type.nil?
    #  redirect_to :action => :index
    #  return
    #end
    
    @subject = type.create(params[:subject])
    
    respond_to do |format|
      if @subject.save
        format.html { redirect_to(subject_path(@subject, :stid => @subject.class::SUBJECT_TYPE), :notice => 'Subject was successfully created.') }
      else
        format.html { render :action => :new }
      end
    end
  end
  
private

  def get_subject_type(subject_type_id)
    case subject_type_id.to_i
    when SubjectType::ENTERPRISE then Enterprise
    when SubjectType::EMPLOYEE then Employee
    when SubjectType::PERSON then Person
    end
  end
  
  def load_attribute_types
    attributes = {}
    if @subject.is_a?(Person) or @subject.is_a?(Employee)
      attributes[:person] = SubjectAttributeType.where('subject_type_id = ?', [SubjectType::PERSON])
    end
    if @subject.is_a?(Employee)
      attributes[:employee] = SubjectAttributeType.where('subject_type_id = ?', [SubjectType::EMPLOYEE])
    end
  end
end
