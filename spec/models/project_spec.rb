require 'rails_helper'

RSpec.describe Project, type: :model do

  # test associations
  it { should belong_to(:user) }
  it { should have_many(:tasks).dependent(:destroy) }

  # test validations
  it { should validate_presence_of(:name) }

  describe 'discard scopes' do
    
    let(:user) { User.create(email: 'test@example.com', password: 'password', name: 'Test User') }
    let!(:active_project) { Project.create(name: 'Active Project', description: 'Active description', user: user) }
    let!(:discarded_project) { Project.create(name: 'Discarded Project', description: 'Discarded description', user: user) }

    before { discarded_project.discard }

    describe '#kept' do
      it 'returns only non-discarded projects' do
        expect(Project.kept).to include(active_project)
        expect(Project.kept).to_not include(discarded_project)
      end
    end

    describe '#discarded' do
      it 'returns only discarded projects' do
        expect(Project.discarded).to include(discarded_project)
        expect(Project.discarded).to_not include(active_project)
      end
    end
  end
end
