class FixCharacterColumnName < ActiveRecord::Migration[8.1]
  def change
    rename_column :characters, :race, :species
  end
end
