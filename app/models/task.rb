class Task < ApplicationRecord
  include Discard::Model

  #association
  belongs_to :project

  #validations
  validates :title, presence: true
  validates :status, presence: true, inclusion: { in: %w[pending in_progress completed] }

  #status enum
  enum :status, { pending: 'pending', in_progress: 'in_progress', completed: 'completed' }, validate: true

  #scopes
  scope :filter_by_status, ->(status) { where(status: status) if status.present? }
  scope :search_by_title, ->(query) { where("title ILIKE ?", "%#{query}%") if query.present? }
end
