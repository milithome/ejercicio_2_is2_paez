Sequel.migration do
  up do
    alter_table(:productos) do
      add_constraint :productos_precio_no_negativo, 'precio >= 0'
      add_unique_constraint [:nombre], name: :productos_nombre_unique
    end

    alter_table(:carritos) do
      add_constraint :carritos_id_carrito_positivo, 'id_carrito > 0'
    end

    alter_table(:carrito_items) do
      add_constraint :carrito_items_cantidad_positiva, 'cantidad > 0'
    end
  end

  down do
    alter_table(:productos) do
      drop_constraint :productos_nombre_unique
      drop_constraint :productos_precio_no_negativo
    end

    alter_table(:carritos) do
      drop_constraint :carritos_id_carrito_positivo
    end

    alter_table(:carrito_items) do
      drop_constraint :carrito_items_cantidad_positiva
    end
  end
end
