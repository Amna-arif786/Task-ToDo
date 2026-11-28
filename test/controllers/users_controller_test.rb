require "test_helper"

class UsersControllerTest < ActionDispatch::IntegrationTest
  test "new" do
    get new_user_path
    assert_response :success
  end

  test "create with valid params" do
    assert_difference("User.count") do
      post user_path, params: { user: { email_address: "new@example.com", password: "password", password_confirmation: "password" } }
    end

    assert_redirected_to root_path
    assert cookies[:session_id]
  end

  test "create with mismatched passwords" do
    assert_no_difference("User.count") do
      post user_path, params: { user: { email_address: "new@example.com", password: "password", password_confirmation: "nope" } }
    end

    assert_response :unprocessable_entity
  end

  test "create with an email address that is already taken" do
    assert_no_difference("User.count") do
      post user_path, params: { user: { email_address: User.take.email_address, password: "password", password_confirmation: "password" } }
    end

    assert_response :unprocessable_entity
  end
end
