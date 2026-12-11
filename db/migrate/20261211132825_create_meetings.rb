class CreateMeetings < ActiveRecord::Migration[7.1]
  def change
    create_table :meetings do |t|
      t.references :customer, null: false, foreign_key: true
      t.date :met_on, null: false
      t.text :raw_memo, null: false
      t.text :issue
      t.text :proposal
      t.string :next_action
      t.date :next_action_due_on
      t.boolean :next_action_done, null: false, default: false

      t.timestamps
    end
  end
end
