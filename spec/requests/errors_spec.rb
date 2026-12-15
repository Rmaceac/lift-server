require "rails_helper"

RSpec.describe "Error envelope", type: :request do
  it "returns a 500 envelope for unexpected errors" do
    allow(Exercise).to receive(:all).and_raise(StandardError, "boom")

    get "/api/v1/exercises"

    expect(response).to have_http_status(:internal_server_error)
    expect(response.parsed_body["error"]["code"]).to eq("internal_error")
  end

  it "names the missing param" do
    post "/api/v1/exercises/batch", params: {}, as: :json

    expect(response).to have_http_status(:bad_request)
    expect(response.parsed_body["error"]["message"]).to end_with(": exercises")
  end
end
