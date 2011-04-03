module Extensions
  module Subject
    def attributes_for(subject_type)
      if self.new_record?
        SubjectAttributeType.where('subject_type_id = ?', [subject_type])
      else
        SubjectAttributeType.where('subject_type_id = ?', [subject_type])
      end
    end
  
    private
    def set_subject_type(item)
      item.subject_type = SubjectType::find(self.class::SUBJECT_TYPE)
    end
  end
end
