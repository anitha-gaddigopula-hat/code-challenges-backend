class AddNotNullToUsersJti < ActiveRecord::Migration[8.1]
  def change
    change_column_null :users, :jti, false
  end
end
