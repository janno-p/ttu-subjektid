class SubjectAttribute < ActiveRecord::Base
  DATA_TYPE_STRING = 1
  DATA_TYPE_NUMBER = 2
  DATA_TYPE_DATE = 3
  
  belongs_to :subject_attribute_type
  
  def name
    "attribute_#{self.subject_attribute_type_id}"
  end
  
  def value=(v)
    case self.data_type
    when DATA_TYPE_STRING
      self.value_text = v
    when DATA_TYPE_NUMBER
      self.value_number = v
    when DATA_TYPE_DATE
      self.value_date = v
    end
  end
  
  def value
    case self.data_type
    when DATA_TYPE_STRING
      return self.value_text
    when DATA_TYPE_NUMBER
      return self.value_number
    when DATA_TYPE_DATE
      return self.value_date
    end
  end
  
  def self.for(subject_type_id, params = nil)
    SubjectAttributeType.find_all_by_subject_type_id(subject_type_id).collect do |t|
      a = SubjectAttribute.new(
        :subject_type_id => t.subject_type_id,
        :subject_attribute_type_id => t.id,
        :orderby => t.orderby,
        :data_type => t.data_type
      )
      a.value = params[a.name] unless params.nil?
      a
    end
  end
end
