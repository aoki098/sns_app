class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
  has_many :posts
  has_many :follows, foreign_key: :follower_id
  has_many :followings, through: :follows, source: :followed
  has_many :passive_follows, class_name: "Follow", foreign_key: :followed_id
  has_many :followers, through: :passive_follows, source: :follower
end
