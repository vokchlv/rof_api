class Campaign < ApplicationRecord
  belongs_to :user

  has_many :campaign_members
  has_many :characters
end
