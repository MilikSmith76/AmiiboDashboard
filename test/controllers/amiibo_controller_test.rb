require "test_helper"

class AmiiboControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get amiibo_index_url
    assert_response :success
  end

  test "should get search" do
    get amiibo_search_url
    assert_response :success
  end

  test "should get show" do
    get amiibo_show_url
    assert_response :success
  end
end
