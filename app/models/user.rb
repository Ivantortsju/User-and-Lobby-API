class User < ApplicationRecord
  has_many :lobby_memberships
  has_many :lobbies, through: :lobby_memberships
  has_many :hosted_lobbies, class_name: 'Lobby', foreign_key: 'host_id'
end
