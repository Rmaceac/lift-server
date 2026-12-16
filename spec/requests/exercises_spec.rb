require "rails_helper"

RSpec.describe "Exercises API", type: :request do
  describe "GET /api/v1/exercises/:id" do
    it "returns the exercise" do
      exercise = Exercise.create!(name: "Squat", equipment: "barbell")

      get "/api/v1/exercises/#{exercise.id}"

      expect(response).to have_http_status(:ok)
      expect(response.parsed_body["data"]["name"]).to eq("Squat")
    end

    it "returns a not_found error for a missing id" do
      get "/api/v1/exercises/999"

      expect(response).to have_http_status(:not_found)
      expect(response.parsed_body["error"]["code"]).to eq("not_found")
    end
  end

  describe "POST /api/v1/exercises" do
    it "creates an exercise" do
      expect {
        post "/api/v1/exercises", params: { name: "Deadlift", equipment: "barbell" }, as: :json
      }.to change(Exercise, :count).by(1)

      expect(response).to have_http_status(:created)
    end

    it "rejects invalid input with details" do
      post "/api/v1/exercises", params: { name: "" }, as: :json

      expect(response).to have_http_status(:bad_request)
      fields = response.parsed_body["error"]["details"].map { |d| d["field"] }
      expect(fields).to include("name")
    end

    it "rejects an empty body with an invalid_input error" do
      post "/api/v1/exercises", params: {}, as: :json

      expect(response).to have_http_status(:bad_request)
      expect(response.parsed_body["error"]["code"]).to eq("invalid_input")
    end
  end

  describe "POST /api/v1/exercises/batch" do
    it "creates every exercise" do
      list = [ { name: "Squat", equipment: "barbell" }, { name: "Pull-Up", equipment: "bodyweight" } ]

      expect {
        post "/api/v1/exercises/batch", params: { exercises: list }, as: :json
      }.to change(Exercise, :count).by(2)

      expect(response).to have_http_status(:created)
      names = response.parsed_body["data"]["exercises"].map { |e| e["name"] }
      expect(names).to eq([ "Squat", "Pull-Up" ])
    end

    it "saves nothing if one exercise is invalid" do
      list = [ { name: "Squat" }, { name: "" } ]

      expect {
        post "/api/v1/exercises/batch", params: { exercises: list }, as: :json
      }.not_to change(Exercise, :count)

      expect(response).to have_http_status(:bad_request)
      expect(response.parsed_body["error"]["code"]).to eq("invalid_input")
    end

    it "reports every invalid exercise with its index" do
      list = [ { name: "" }, { name: "Row", equipment: "rope" }, { name: "" } ]
      post "/api/v1/exercises/batch", params: { exercises: list }, as: :json

      indexes = response.parsed_body["error"]["details"].map { |d| d["index"] }
      expect(indexes).to eq([ 0, 1, 2 ])
    end

    it "rejects batches that contain identical exercises" do
      list = [ { name: "Squat" }, { name: "Squat" } ]

      expect {
        post "/api/v1/exercises/batch", params: { exercises: list }, as: :json
      }.not_to change(Exercise, :count)
      expect(response).to have_http_status(:bad_request)

      indexes = response.parsed_body["error"]["details"].map { |d| d["index"] }
      expect(indexes).to eq([ 1 ])
    end
  end

  describe "PATCH /api/v1/exercises/:id" do
    it "updates the exercise" do
      exercise = Exercise.create!(name: "Squat", equipment: "barbell")
      patch "/api/v1/exercises/#{exercise.id}", params: { equipment: "dumbbell" }, as: :json

      expect(response).to have_http_status(:ok)
      expect(response.parsed_body["data"]["equipment"]).to eq("dumbbell")
    end

    it "returns not_found for an id that doesn't exist" do
      patch "/api/v1/exercises/999", params: { equipment: "dumbbell" }, as: :json

      expect(response).to have_http_status(:not_found)
      expect(response.parsed_body["error"]["code"]).to eq("not_found")
    end

    it "rejects an update request with duplicate name with a 400" do
      exercise1 = Exercise.create!(name: "Squat", equipment: "barbell")
      exercise2 = Exercise.create!(name: "Pull-Up", equipment: "bodyweight")
      patch "/api/v1/exercises/#{exercise2.id}", params: { name: "Squat" }, as: :json

      expect(response).to have_http_status(:bad_request)
      expect(response.parsed_body["error"]["code"]).to eq("invalid_input")
      expect(exercise2.reload.name).to eq("Pull-Up")
    end
  end

  describe "DELETE /api/v1/exercises/:id" do
    it "deletes an exercise once then returns not_found" do
      exercise = Exercise.create!(name: "Squat", equipment: "barbell")
      delete "/api/v1/exercises/#{exercise.id}"

      expect(response).to have_http_status(:ok)
      expect(response.parsed_body["data"]["deleted"]).to eq(true)

      delete "/api/v1/exercises/#{exercise.id}"

      expect(response).to have_http_status(:not_found)
      expect(response.parsed_body["error"]["code"]).to eq("not_found")
    end

    it "does not delete an exercise included in an existing program" do
      squat = Exercise.create!(name: "Squat")
      program = User.create!(email: "lifter@example.com").programs.create!(name: "Strength 101")
      day = program.blocks.create!(name: "Accumulation", position: 0).days.create!(name: "Day A", position: 0)
      entry = day.entries.create!(exercise: squat, position: 0)
      delete "/api/v1/exercises/#{squat.id}"

      expect(response).to have_http_status(:conflict)
      expect(response.parsed_body["error"]["code"]).to eq("conflict")
      expect(Exercise.exists?(squat.id)).to be(true)
    end
  end
end
