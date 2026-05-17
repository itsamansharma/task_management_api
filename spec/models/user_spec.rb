require 'rails_helper'

RSpec.describe User, type: :model do
  subject { User.new(name: 'Test User', email: 'unique@example.com', password: 'password123') }

  # test associations
  it { should have_many(:projects).dependent(:destroy) }

  # test validations
  it { should validate_presence_of(:email) }
  it { should validate_presence_of(:password) }
  it { should validate_presence_of(:name) }
  it { should validate_uniqueness_of(:email).case_insensitive }
end
