class Project < ApplicationRecord
  include Discard::Model

  #associations
  belongs_to :user
  has_many :tasks, dependent: :destroy

  #validation
  validates :name, presence: true
end
