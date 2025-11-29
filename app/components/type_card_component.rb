# frozen_string_literal: true

class TypeCardComponent < ViewComponent::Base
  def initialize(type:)
    @type = type
  end
end
