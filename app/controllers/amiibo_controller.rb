class AmiiboController < ApplicationController
  def initialize
    @amiibo_api_client = AmiiboApi.new
  end

  def index
    @data = @amiibo_api_client.get_all_amiibos()
    render layout: "application"
  end

  def search
    filter = {}

    type = params[:type]
    if type
      filter[:type] = type
    end

    name = params[:name]
    if name
      filter[:name] = name
    end

    series = params[:series]
    if series
      filter[:series] = series
    end

    character = params[:character]
    if character
      filter[:character] = character
    end

    @data = @amiibo_api_client.get_amiibos_search(filter)
    render layout: "application"
  end

  def show
    id = params.expect(:id)

    @data = @amiibo_api_client.new.get_amiibo(id)
    render layout: "application"
  end
end
