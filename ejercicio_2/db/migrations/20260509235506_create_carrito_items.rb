Sequel.migration do
  up do
    create_table(:carrito_items) do
      primary_key :id
      foreign_key :id_carrito, :carritos, null: false, on_delete: :cascade
      foreign_key :id_producto, :productos, null: false, on_delete: :restrict
      Integer :cantidad, null: false
    end
  end

  down do
    drop_table(:carrito_items)
  end
end
