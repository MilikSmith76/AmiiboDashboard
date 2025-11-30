# frozen_string_literal: true

class SeriesCardComponent < ViewComponent::Base
  def initialize(series:)
    @series = series
  end
end
