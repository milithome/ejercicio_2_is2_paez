Sequel.migration do
  up do
    alter_table(:carritos) do
      drop_column :items
    end
  end

  down do
    alter_table(:carritos) do
      add_column :items, :json
    end
  end
end
