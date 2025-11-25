require "rest-client"

class AmiiboApi
  def initialize
    @base_url = "https://www.amiiboapi.com/api/"
    @routes = { amiibo: "amiibo", type: "type", series: "gameseries" }
  end

  def get_all_amiibos
    data = fetchResponse("#{@routes.fetch("amiibo")}")
    data
  end

  def get_amiibos_search(filter)
    data = fetchResponse("#{@routes.fetch("amiibo")}/?#{filter.to_query()}")
    data
  end

  def get_amiibo(id)
    data = fetchResponse("#{@routes.fetch("amiibo")}/?id=#{id}")
    data
  end

  def get_all_types
    data = fetchResponse("#{@routes.fetch("type")}")
    data
  end

  def get_types_search(filter)
    data = fetchResponse("#{@routes.fetch("type")}/?#{filter.to_query()}")
    data
  end

  def get_type(id)
    data = fetchResponse("#{@routes.fetch("type")}/?key=#{id}")
    data
  end

  def get_all_series
    data = fetchResponse("#{@routes.fetch("series")}")
    data
  end

  def get_series_search(filter)
    data = fetchResponse("#{@routes.fetch("series")}/?#{filter.to_query()}")
    data
  end

  def get_series(id)
    data = fetchResponse("#{@routes.fetch("series")}/?key=#{id}")
    data
  end

  private

  def fetchResponse(path)
    end_point = "#{@base_url}/#{path}"

    response = Rails.cache.fetch(path, expires_in: 1.hours) do
      RestClient.get(end_point)
    end

    response.body[:amiibo]
  end
end
