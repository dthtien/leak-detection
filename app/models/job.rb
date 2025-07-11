class Job < ApplicationRecord
  belongs_to :client
  belongs_to :user
end
