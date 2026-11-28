class TodosController < ApplicationController
  before_action :set_todo, only: %i[edit update destroy]

  def index
    @todo = Todo.new
    load_todos
  end

  def edit
  end

  def create
    @todo = Current.user.todos.new(todo_params)

    if @todo.save
      redirect_to todos_path, notice: "Todo added."
    else
      load_todos
      render :index, status: :unprocessable_entity
    end
  end

  def update
    if @todo.update(todo_params)
      redirect_to todos_path, notice: "Todo updated."
    else
      redirect_to todos_path, alert: "Could not update todo."
    end
  end

  def destroy
    @todo.destroy
    redirect_to todos_path, notice: "Todo deleted."
  end

  private

  def load_todos
    @uncompleted_todos = Current.user.todos.uncompleted.order(created_at: :desc)
    @completed_todos   = Current.user.todos.completed.order(updated_at: :desc)
    @cancelled_todos   = Current.user.todos.cancelled.order(updated_at: :desc)
  end

  def set_todo
    @todo = Current.user.todos.find(params[:id])
  end

  def todo_params
    params.require(:todo).permit(:heading, :description, :target_time, :status)
  end
end
