class TypeController < ApplicationController
  def index
    @data = @amiibo_api_client.get_all_types()
    render layout: "application"
  end

  def search
    @data = @amiibo_api_client.get_all_amiibos()
    render layout: "application"
  end

  def show
    @data = @amiibo_api_client.get_all_amiibos()
    render layout: "application"
  end
end
