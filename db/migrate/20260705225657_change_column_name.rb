class ChangeColumnName < ActiveRecord::Migration[8.1]
  def change
    rename_column :events, :public, :public_status
  end
end
