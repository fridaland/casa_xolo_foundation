class ChangeFosterableDefaultToTrue < ActiveRecord::Migration[8.1]
  def change
    change_column_default :pets, :fosterable, from: false, to: true
    Pet.where(fosterable: false).update_all(fosterable: true)
  end
end
