require "test_helper"

class TodosControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = User.take
    sign_in_as @user
  end

  test "index" do
    get todos_path
    assert_response :success

    assert_select "details summary", /\+ Add task/
    assert_select "input[name='todo[heading]']"
    assert_select "textarea[name='todo[description]']"
    assert_select "input[name='todo[target_time]']"
  end

  test "index shows only the first five uncompleted todos" do
    7.times { |i| @user.todos.create!(heading: "task #{i + 1}") }

    get todos_path

    assert_select "h3", count: 5, text: /task \d/
    assert_select "a", text: "Show 2 more"
  end

  test "index loads more todos each time show more is clicked" do
    7.times { |i| @user.todos.create!(heading: "task #{i + 1}") }

    get todos_path, params: { uncompleted: 6 }

    assert_select "h3", count: 6, text: /task \d/
    assert_select "a", text: "Show 1 more"
    assert_select "a", text: "Show less"

    get todos_path, params: { uncompleted: 10 }

    assert_select "h3", count: 7, text: /task \d/
    assert_select "a", text: "Show 1 more", count: 0
  end

  test "cancelled todos stay hidden until you show them" do
    @user.todos.create!(heading: "dropped one", status: :cancelled)

    get todos_path
    assert_select "#cancelled-todos", 0

    get todos_path, params: { open: "cancelled" }
    assert_select "#cancelled-todos h3", text: /dropped one/
  end

  test "create" do
    assert_difference -> { @user.todos.count } do
      post todos_path, params: { todo: { heading: "buy milk", description: "2 litres", target_time: (Time.current + 2.days).strftime("%Y-%m-%dT%H:%M") } }
    end

    assert_redirected_to todos_path

    follow_redirect!
    assert_select "h3", text: "buy milk"
    assert_select "p", /2 litres/
    assert_select "div", /Todo added/
  end

  test "create keeps description and target time optional" do
    assert_difference -> { @user.todos.count } do
      post todos_path, params: { todo: { heading: "call sam" } }
    end

    assert_redirected_to todos_path
  end

  test "create without a heading" do
    assert_no_difference -> { @user.todos.count } do
      post todos_path, params: { todo: { heading: "", description: "notes" } }
    end

    assert_response :unprocessable_entity
    assert_select "div", /Heading can't be blank/
  end
end
