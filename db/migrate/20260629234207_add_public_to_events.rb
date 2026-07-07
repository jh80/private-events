class AddPublicToEvents < ActiveRecord::Migration[8.1]
  def change
    add_column :events, :public, :boolean, default: false, null: false
  end
end
