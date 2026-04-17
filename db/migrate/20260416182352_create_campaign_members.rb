class CreateCampaignMembers < ActiveRecord::Migration[8.1]
  def change
    create_table :campaign_members do |t|
      t.references :user, null: false, foreign_key: true
      t.references :campaign, null: false, foreign_key: true
      t.string :role

      t.timestamps
    end
  end
end
