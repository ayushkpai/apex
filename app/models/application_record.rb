class ApplicationRecord < ActiveRecord::Base
  primary_abstract_class

  HTTP_URL_FORMAT = %r{\Ahttps?://\S+\z}i
end
