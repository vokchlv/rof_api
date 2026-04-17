class ChangeCampaignIdToNullableInCharacters < ActiveRecord::Migration[8.1]
  def change
    change_column_null :characters, :campaign_id, true
  end
end
