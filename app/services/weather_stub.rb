class WeatherStub
  # Keyed by effort id so each effort gets a stable, deterministic weather record.
  # Picked to span head/tail/cross/calm cases for an interesting demo.
  WEATHER = {
    "effort-1"  => { wind_speed_mps: 6.8, wind_dir_deg:  40, temp_c: 12.4, pressure_hpa: 1015 }, # tailwind
    "effort-2"  => { wind_speed_mps: 3.1, wind_dir_deg: 130, temp_c: 18.7, pressure_hpa: 1012 }, # crosswind
    "effort-3"  => { wind_speed_mps: 0.8, wind_dir_deg: 200, temp_c: 21.2, pressure_hpa: 1018 }, # calm
    "effort-4"  => { wind_speed_mps: 7.2, wind_dir_deg: 215, temp_c: 28.5, pressure_hpa: 1009 }, # strong headwind
    "effort-5"  => { wind_speed_mps: 4.2, wind_dir_deg: 240, temp_c: 22.1, pressure_hpa: 1013 }, # moderate headwind
    "effort-6"  => { wind_speed_mps: 5.5, wind_dir_deg:  35, temp_c: 16.0, pressure_hpa: 1020 }, # tailwind
    "effort-7"  => { wind_speed_mps: 9.1, wind_dir_deg: 230, temp_c: 14.8, pressure_hpa: 1006 }, # gnarly headwind
    "effort-8"  => { wind_speed_mps: 2.4, wind_dir_deg: 310, temp_c: 11.3, pressure_hpa: 1022 }, # crosswind
    "effort-9"  => { wind_speed_mps: 8.5, wind_dir_deg: 225, temp_c:  6.5, pressure_hpa: 1011 }, # cold + headwind
    "effort-10" => { wind_speed_mps: 4.7, wind_dir_deg:  50, temp_c: 17.9, pressure_hpa: 1014 }  # tailwind
  }.freeze

  def self.for(effort_id)
    WEATHER.fetch(effort_id) do
      { wind_speed_mps: 0.0, wind_dir_deg: 0, temp_c: 20.0, pressure_hpa: 1013 }
    end
  end
end
