class AddNameToChats < ActiveRecord::Migration[8.1]
  def change
    add_column :chats, :name, :string
  end
end
