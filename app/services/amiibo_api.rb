require "rest-client"

class AmiiboApi
  def initialize
    @base_url = "https://www.amiiboapi.com/api/"
    @routes = { amiibo: "amiibo", type: "type", series: "gameseries" }
  end

  def get_all_amiibos
    data = fetchResponse("#{@routes[:amiibo]}")
    data
  end

  def get_amiibos_search(filter)
    data = fetchResponse("#{@routes[:amiibo]}/?#{filter.to_query()}")
    data
  end

  def get_amiibo(id)
    data = fetchResponse("#{@routes[:amiibo]}/?id=#{id}")
    data
  end

  def get_all_types
    data = fetchResponse("#{@routes[:type]}")
    data
  end

  def get_types_search(filter)
    data = fetchResponse("#{@routes[:type]}/?#{filter.to_query()}")
    data
  end

  def get_type(id)
    data = fetchResponse("#{@routes[:type]}/?key=#{id}")
    data
  end

  def get_all_series
    data = fetchResponse("#{@routes[:series]}")
    data
  end

  def get_series_search(filter)
    data = fetchResponse("#{@routes[:series]}/?#{filter.to_query()}")
    data
  end

  def get_series(id)
    data = fetchResponse("#{@routes[:series]}/?key=#{id}")
    data
  end

  private

  def fetchResponse(path)
    end_point = "#{@base_url}#{path}"

    response = Rails.cache.fetch(path, expires_in: 1.hours) do
      RestClient.get(end_point)
    end

    JSON.parse(response.body)["amiibo"]
  end
end
