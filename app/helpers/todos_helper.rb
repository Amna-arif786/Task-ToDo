module TodosHelper
  SHOWN_PER_SECTION = 5
  LOAD_MORE_STEP = 10

  def section_todos(todos, key)
    todos.first(shown_count(key))
  end

  def section_toggle_link(key, total)
    return if total <= SHOWN_PER_SECTION

    shown = [ shown_count(key), total ].min
    links = []

    if shown < total
      step = [ LOAD_MORE_STEP, total - shown ].min
      links << link_to("Show #{step} more", todos_url_with(key => shown + step),
        class: "text-xs font-medium text-blue-600 hover:underline")
    end

    if shown > SHOWN_PER_SECTION
      links << link_to("Show less", todos_url_with(key => nil),
        class: "text-xs font-medium text-gray-500 hover:text-gray-800 hover:underline")
    end

    tag.div(safe_join(links), class: "flex items-center gap-3")
  end

  def cancelled_open?
    params[:open] == "cancelled"
  end

  def delete_confirm_message(todo)
    "#{truncate(todo.heading, length: 40)} will be permanently deleted. This can't be undone."
  end

  def todos_url_with(overrides = {})
    todos_path(request.query_parameters.merge(overrides.stringify_keys).compact)
  end

  private
    def shown_count(key)
      count = params[key].to_i
      count > 0 ? count : SHOWN_PER_SECTION
    end
end
