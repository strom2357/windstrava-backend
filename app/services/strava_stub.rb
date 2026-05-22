class StravaStub
  SEGMENT = {
    id: "old-la-honda",
    name: "Old La Honda Road",
    distance_m: 5634,
    avg_grade: 0.075,
    bearing_deg: 220
  }.freeze

  EFFORTS = [
    { id: "effort-1",  started_at: "2025-04-12T08:14:00Z", time_s: 1742 },
    { id: "effort-2",  started_at: "2025-05-03T17:22:00Z", time_s: 1681 },
    { id: "effort-3",  started_at: "2025-06-18T09:05:00Z", time_s: 1610 },
    { id: "effort-4",  started_at: "2025-07-22T18:45:00Z", time_s: 1593 },
    { id: "effort-5",  started_at: "2025-08-12T15:42:00Z", time_s: 1620 },
    { id: "effort-6",  started_at: "2025-09-04T07:30:00Z", time_s: 1576 },
    { id: "effort-7",  started_at: "2025-10-15T16:10:00Z", time_s: 1715 },
    { id: "effort-8",  started_at: "2025-11-08T11:00:00Z", time_s: 1668 },
    { id: "effort-9",  started_at: "2026-01-19T13:25:00Z", time_s: 1789 },
    { id: "effort-10", started_at: "2026-03-07T10:50:00Z", time_s: 1652 }
  ].freeze

  def self.segment
    SEGMENT
  end

  def self.efforts
    EFFORTS
  end
end
