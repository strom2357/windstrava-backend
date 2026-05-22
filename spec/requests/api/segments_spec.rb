require "rails_helper"

RSpec.describe "GET /api/segments/:id/efforts", type: :request do
  before { get "/api/segments/old-la-honda/efforts" }

  it "responds 200" do
    expect(response).to have_http_status(:ok)
  end

  it "returns the segment metadata" do
    segment = JSON.parse(response.body).fetch("segment")
    expect(segment).to include(
      "id" => "old-la-honda",
      "name" => "Old La Honda Road"
    )
    expect(segment["distance_m"]).to be_a(Numeric)
    expect(segment["avg_grade"]).to be_a(Numeric)
    expect(segment["bearing_deg"]).to be_a(Numeric)
  end

  it "returns 8-12 efforts" do
    efforts = JSON.parse(response.body).fetch("efforts")
    expect(efforts.length).to be_between(8, 12)
  end

  it "each effort has the expected shape including nested weather" do
    efforts = JSON.parse(response.body).fetch("efforts")
    efforts.each do |effort|
      expect(effort).to include("id", "started_at", "time_s", "weather")
      expect(effort["weather"]).to include(
        "wind_speed_mps", "wind_dir_deg", "temp_c", "pressure_hpa"
      )
    end
  end

  it "ignores the segment id (prototype only knows one segment)" do
    get "/api/segments/anything-goes/efforts"
    expect(response).to have_http_status(:ok)
    expect(JSON.parse(response.body).dig("segment", "id")).to eq("old-la-honda")
  end
end
