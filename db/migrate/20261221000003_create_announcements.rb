class CreateAnnouncements < ActiveRecord::Migration[8.1]
  def change
    create_table :announcements do |t|
      t.string :kind, null: false
      t.string :title, null: false
      t.text :body, null: false
      t.date :event_date
      t.boolean :published, default: false, null: false
      t.timestamps
    end
    
    add_index :announcements, [:kind, :published, :event_date]
    add_check_constraint :announcements, "kind IN ('news','event')", name: "announcements_kind_check"
  end
end
