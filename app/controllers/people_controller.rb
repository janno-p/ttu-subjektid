class PeopleController < ApplicationController
  def new
    @person = Person.new
    @person.properties = SubjectAttribute.for(SubjectType::PERSON)
  end
  
  def create
    @person = Person.new(params[:person])
    @person.properties = SubjectAttribute.for(SubjectType::PERSON, params[:person_properties])

    if params[:is_customer]
      @person.customer = Customer.new
    end
    
    if @person.is_customer?
      @person.customer.properties = SubjectAttribute.for(SubjectType::CUSTOMER, params[:customer_properties])
    end
    
    if transactional_save
      redirect_to(edit_person_path(@person), :notice => 'Person was successfully created.')
    else
      render :action => :new
    end
  end
  
  def edit
    @person = Person.find(params[:id])
  end
  
  def update
    @person = Person.find(params[:id])
    if @person.update_attributes(params[:person])
      redirect_to(edit_person_path(@person), :notice => 'Person was successfully updated.')
    else
      render :action => :edit
    end
  end
  
  def destroy
    @person = Person.find(params[:id])
    @person.destroy
    redirect_to(root_url)
  end
  
private
  def transactional_save
    begin
      Person.transaction do
        @person.save!
        @person.customer.subject_id = @person.id
        @person.customer.subject_type_id = SubjectType::PERSON
        @person.customer.save!
      end
      true
    rescue
      false
    end
  end
end