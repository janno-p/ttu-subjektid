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
  
  def attribute_field(object_name, attribute)
    html = label(object_name, "attribute_#{attribute.orderby}", attribute.type_name)
    html << '<br />'.html_safe
    html << text_field(object_name, "attribute_#{attribute.orderby}")
  end
end
