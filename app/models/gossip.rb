class Gossip < ApplicationRecord
  belongs_to :user
  has_many :comments, dependent: :destroy
  has_many :gossip_tags
  has_many :tags, through: :gossip_tags
  
  validates :title, length: {in: 3..14}
  validates :content, :title, presence: true
end
