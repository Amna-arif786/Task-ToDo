class AddHeadingAndTargetTimeToTodos < ActiveRecord::Migration[8.1]
  def up
    add_column :todos, :heading, :string
    add_column :todos, :target_time, :datetime
    change_column :todos, :description, :text

    # pehle se maujood tasks ka description hi heading bana do
    execute "UPDATE todos SET heading = description"
  end

  def down
    remove_column :todos, :heading
    remove_column :todos, :target_time
    change_column :todos, :description, :string
  end
end
