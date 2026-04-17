class CreateCampaigns < ActiveRecord::Migration[8.1]
  def change
    create_table :campaigns do |t|
      t.string :name
      t.boolean :status
      t.string :access_code
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
