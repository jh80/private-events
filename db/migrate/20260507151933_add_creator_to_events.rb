class AddCreatorToEvents < ActiveRecord::Migration[8.1]
  def change
    add_reference :events, :creator, null: false, foreign_key: { to_table: :users }
    add_column :events, :name, :string, default: "A Grand Old Time"
  end
end
