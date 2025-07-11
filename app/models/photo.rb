class Photo < ApplicationRecord
  belongs_to :room
  belongs_to :test
end
