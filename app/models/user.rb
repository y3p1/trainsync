class User < ApplicationRecord
  belongs_to :organization
  has_many :training_records
end
