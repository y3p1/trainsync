class CreateTrainingRecords < ActiveRecord::Migration[8.1]
  def change
    create_table :training_records do |t|
      t.string :title
      t.string :status
      t.datetime :completed_at
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
