Sequel.migration do
  up do
    create_table(:promos) do
      primary_key :id
      String :nombre, null: false
      Integer :descuento, null: false
      Date :created_on
      Date :updated_on
    end

    create_table(:promos_productos) do
      primary_key :id
      foreign_key :id_promo, :promos, null: false, on_delete: :cascade
      foreign_key :id_producto, :productos, null: false, on_delete: :restrict
      unique %i[id_promo id_producto], name: :promos_productos_par_unique
    end
  end

  down do
    drop_table(:promos_productos)
    drop_table(:promos)
  end
end
