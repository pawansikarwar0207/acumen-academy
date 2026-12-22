class CreateInquiries < ActiveRecord::Migration[8.1]
  def change
    create_table :inquiries do |t|
      t.string :kind, null: false
      t.string :adult_name, null: false
      t.string :email, null: false
      t.string :phone
      t.string :grade
      t.date :preferred_date
      t.text :message
      t.string :status, null: false, default: "new"
      t.timestamps
    end
    
    add_index :inquiries, [:kind, :status, :created_at]
    add_check_constraint :inquiries, "kind IN ('admission','information','tour','contact','career','donation')", name: "inquiries_kind_check"
    add_check_constraint :inquiries, "status IN ('new','reviewing','closed')", name: "inquiries_status_check"
  end
end
