module Extensions
  module Subject
    private
    def set_subject_type(item)
      item.subject_type = SubjectType::find(self.class::SUBJECT_TYPE)
    end
  end
end
