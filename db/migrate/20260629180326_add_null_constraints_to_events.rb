class AddNullConstraintsToEvents < ActiveRecord::Migration[8.1]
  def change
    change_column_null :events, :name, false
  end
end
