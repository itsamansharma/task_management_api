require 'rails_helper'

RSpec.describe Task, type: :model do
  # test associations
  it { should belong_to(:project) }

  # test validations
  it { should validate_presence_of(:title) }
  it { should validate_presence_of(:status) }

  # test scopes
  describe 'scopes' do

    let(:user) { User.create(email: 'test@example.com', password: 'password', name: 'Test User') }
    let(:project) { Project.create(name: 'Test Project', description: 'Test description', user: user) }
    let!(:pending_task) { Task.create(title: 'Pending Task', description: 'Pending description', project: project, status: 'pending') }
    let!(:completed_task) { Task.create(title: 'Completed Task', description: 'Completed description', project: project, status: 'completed') }
    let!(:discarded_task) { Task.create(title: 'Discarded Task', description: 'Discarded description', project: project, status: 'pending') }

    before { discarded_task.discard }

    # testing the filter by status scope
    describe '.filter_by_status' do
      it 'returns tasks matching the given status' do
        expect(Task.filter_by_status('pending')).to include(pending_task)
        expect(Task.filter_by_status('pending')).to_not include(completed_task)
        expect(Task.filter_by_status('completed')).to include(completed_task)
        expect(Task.filter_by_status('completed')).to_not include(pending_task)
      end
    end

    describe '#kept' do
      it 'returns only non-discarded tasks' do
        expect(Task.kept).to include(pending_task)
        expect(Task.kept).to include(completed_task)
        expect(Task.kept).to_not include(discarded_task)
      end
    end

    describe '#discarded' do
      it 'returns only discarded tasks' do
        expect(Task.discarded).to include(discarded_task)
        expect(Task.discarded).to_not include(pending_task)
        expect(Task.discarded).to_not include(completed_task)
      end
    end

    # testing the search by title scope
    describe '.search_by_title' do
      it 'returns tasks matching the title query' do
        expect(Task.search_by_title('Pending')).to include(pending_task)
        expect(Task.search_by_title('Pending')).to_not include(completed_task)
      end

      it 'returns case-insensitive results' do
        expect(Task.search_by_title('pending')).to include(pending_task)
      end
    end
  end
end
