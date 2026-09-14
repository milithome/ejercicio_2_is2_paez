Sequel.migration do
  up do
    create_table(:carritos) do
      primary_key :id
      json :items
      Date :created_on
      Date :updated_on
    end
  end

  down do
    drop_table(:carritos)
  end
end
