class User < ApplicationRecord
  has_secure_password

  validates :email, presence: true, uniqueness: true
  validates :username, presence: true, uniqueness: true

  has_many :characters
  has_many :campaigns
  has_many :campaign_members
  has_many :refresh_tokens

  # Zugriff auf alle Kampagnen denen der Spieler beigetreten ist ohne Campaign_members umweg
  has_many :joined_campaigns, through: :campaign_members, source: :campaign
end
