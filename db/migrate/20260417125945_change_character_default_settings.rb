class ChangeCharacterDefaultSettings < ActiveRecord::Migration[8.1]
  def change
    change_column_default :characters, :level, 1
    change_column_default :characters, :stats, ''
  end
end
