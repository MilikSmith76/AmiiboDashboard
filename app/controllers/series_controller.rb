class SeriesController < ApplicationController
  def initialize
    @amiibo_api_client = AmiiboApi.new
  end

  def index
    @data = @amiibo_api_client.get_all_series()
    render layout: "application"
  end

  def search
    filter = {}

    name = params[:name]
    if name
      filter[:name] = name
    end

    @data = @amiibo_api_client.get_series_search(filter)
    render layout: "application"
  end

  def show
    id = params.expect(:id)

    @data = @amiibo_api_client.get_series(id)
    render layout: "application"
  end
end
