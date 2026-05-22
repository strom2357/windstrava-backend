module Api
  class SegmentsController < ApplicationController
    def efforts
      segment = StravaStub.segment

      efforts = StravaStub.efforts.map do |effort|
        effort.merge(weather: WeatherStub.for(effort[:id]))
      end

      render json: { segment: segment, efforts: efforts }
    end
  end
end
