class Lobby < ApplicationRecord
  has_many :lobby_memberships
  has_many :users, through: :lobby_memberships
  belongs_to :host, class_name: 'User'
end
