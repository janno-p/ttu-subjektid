# -*- coding: utf-8 -*-

module SubjectsHelper
  def new_subject_form_title(subject)
    word = case @subject
    when Person then 'isiku'
    when Employee then 'töötaja'
    when Enterprise then 'ettevõtte'
    else raise "Vigane subjekti tüüp: #{@subject.class.name}"
    end
    "Uue #{word} lisamine"
  end
end
