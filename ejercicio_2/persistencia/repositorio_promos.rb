require_relative './abstract_repository'
require_relative '../dominio/promo'
require_relative '../dominio/producto'
require_relative '../dominio/promos_factory'

class RepositorioPromos < AbstractRepository
  self.table_name = :promos
  self.model_class = 'Promo'

  def find_por_nombre_y_producto(nombre_promo, nombre_producto)
    found = dataset
            .join(:promos_productos, id_promo: :id)
            .join(:productos, id: Sequel[:promos_productos][:id_producto])
            .where(
              Sequel[:promos][:nombre] => nombre_promo,
              Sequel[:productos][:nombre] => nombre_producto
            )
            .first
    found.nil? ? nil : load_object(found)
  end

  def find_por_producto(nombre_producto)
    found = dataset
            .join(:promos_productos, id_promo: :id)
            .join(:productos, id: Sequel[:promos_productos][:id_producto])
            .where(Sequel[:productos][:nombre] => nombre_producto)
            .first
    found.nil? ? nil : load_object(found)
  end

  protected

  def load_object(a_hash)
    promo = PromosFactory.new.crear(a_hash[:nombre], a_hash[:descuento])
    promo.id = a_hash[:id]
    productos_dataset(a_hash[:id]).each do |producto_hash|
      promo.productos << Producto.new(
        producto_hash[:nombre],
        producto_hash[:precio],
        producto_hash[:id_producto]
      )
    end
    promo
  end

  def changeset(promo)
    {
      nombre: promo.nombre,
      descuento: promo.descuento_sobre_el_total
    }
  end

  def insert(a_promo)
    internal_id = dataset.insert(insert_changeset(a_promo))
    persistir_productos(a_promo, internal_id)
    a_promo.id = internal_id
    a_promo
  end

  def update(a_promo)
    internal_id = find_dataset_by_id(a_promo.id).get(:id)
    find_dataset_by_id(a_promo.id).update(update_changeset(a_promo))
    persistir_productos(a_promo, internal_id)
    a_promo
  end

  private

  def productos_dataset(internal_id)
    DB[:promos_productos]
      .join(:productos, id: :id_producto)
      .where(Sequel[:promos_productos][:id_promo] => internal_id)
      .select(
        Sequel[:productos][:id].as(:id_producto),
        Sequel[:productos][:nombre],
        Sequel[:productos][:precio]
      )
  end

  def persistir_productos(a_promo, internal_id)
    DB[:promos_productos].where(id_promo: internal_id).delete
    a_promo.productos.each do |producto|
      DB[:promos_productos].insert(id_promo: internal_id, id_producto: producto.id)
    end
  end
end
