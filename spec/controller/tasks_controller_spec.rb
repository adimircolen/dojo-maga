require 'rails_helper'

RSpec.describe TasksController, type: :controller do
  # let!(:task) {task.create!(title: 'Rails')}

  describe "GET index" do
    it "deve retornar 200" do
      get :index 
      expect(response).to have_http_status(:ok)
    end
    
    it "deve retornar 200 de uma forma diferente" do
      get :index 
      expect(response.status).to eq(200)
    end

    it "deve retornar uma lista vazia" do
      get :index
      expect(response.body).to eq("[]")
    end

    it "deve retornar todas as tasks" do
      get :index
      expect(response.body).to eq(1)
    end
  end 
end
 