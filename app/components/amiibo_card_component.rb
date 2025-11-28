# frozen_string_literal: true

class AmiiboCardComponent < ViewComponent::Base
  def initialize(amiibo:)
    @amiibo = amiibo
  end
end
