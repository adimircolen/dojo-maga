require 'rails_helper'

RSpec.describe Task, type: :model do
  it 'é válido com título presente' do
    task = Task.new(title: 'Nova Tarefa')
    expect(task).to be_valid
  end

  it 'é inválido sem título' do
    task = Task.new(title: nil)
    expect(task).not_to be_valid
  end
end
