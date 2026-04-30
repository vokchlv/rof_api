class CreateSpecies < ActiveRecord::Migration[8.1]
  def change
    create_table :species do |t|
      t.string :title
      t.string :description

      t.timestamps
    end
  end
end
