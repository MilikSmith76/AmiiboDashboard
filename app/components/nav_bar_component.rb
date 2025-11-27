# frozen_string_literal: true

class NavBarComponent < ViewComponent::Base
  def initialize
    @links = [
      {
        href: "/amiibo",
        name: "Amiibo"
      },
      {
        href: "/type",
        name: "Type"
      },
      {
        href: "/series",
        name: "Series"
      }
    ]
  end
end
