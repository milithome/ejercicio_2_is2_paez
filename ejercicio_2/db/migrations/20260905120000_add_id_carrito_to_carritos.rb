Sequel.migration do
  up do
    alter_table(:carritos) do
      add_column :id_carrito, Integer
    end

    run 'UPDATE carritos SET id_carrito = id'

    alter_table(:carritos) do
      set_column_not_null :id_carrito
      add_unique_constraint [:id_carrito]
    end
  end

  down do
    alter_table(:carritos) do
      drop_column :id_carrito
    end
  end
end
