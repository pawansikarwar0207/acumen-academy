class AddAccountStatusToUsers < ActiveRecord::Migration[8.1]
  def change
    add_column :users, :account_active, :boolean, default: true, null: false
    add_column :users, :account_session_version, :bigint, default: 0, null: false
  end
end
