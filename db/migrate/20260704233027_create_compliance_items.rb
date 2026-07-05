class CreateComplianceItems < ActiveRecord::Migration[8.1]
  def change
    create_table :compliance_items do |t|
      t.string :title
      t.text :description
      t.boolean :required
      t.boolean :completed
      t.references :organization, null: false, foreign_key: true

      t.timestamps
    end
  end
end
