class AddAccountRoleToUsers < ActiveRecord::Migration[8.1]
  def change
    add_column :users, :account_role, :string, default: "general_user", null: false
    add_index :users, :account_role
    add_check_constraint :users, "account_role IN ('general_user', 'teacher', 'student', 'parent')", name: "users_account_role_check"
  end
end
