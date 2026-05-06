class CreateAssignments < ActiveRecord::Migration[8.1]
  def change
    create_table :assignments do |t|
      t.references :complaint, null: false, foreign_key: true
      t.references :admin, foreign_key: { to_table: :users }
      t.string :note

      t.timestamps
    end
  end
end
