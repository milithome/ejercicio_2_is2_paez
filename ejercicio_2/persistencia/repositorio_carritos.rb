require_relative './abstract_repository'
require_relative '../dominio/carrito'
require_relative '../dominio/producto'
require_relative '../dominio/excepciones/object_not_found'

class RepositorioCarritos < AbstractRepository
  self.table_name = :carritos
  self.model_class = 'Carrito'

  def find(id_carrito)
    found_record = dataset.where(id_carrito: id_carrito).first
    raise ObjectNotFound.new(self.class.model_class, id_carrito) if found_record.nil?

    load_object found_record
  end

  protected

  def insert_changeset(a_carrito)
    super.merge(id_carrito: a_carrito.id)
  end

  def load_object(a_hash)
    carrito = Carrito.new(a_hash[:id_carrito])
    items_dataset(a_hash[:id]).each do |item|
      carrito.agregar_producto(
        Producto.new(item[:nombre], item[:precio], item[:id_producto]),
        item[:cantidad]
      )
    end
    carrito
  end

  def changeset(_a_carrito)
    {}
  end

  def find_dataset_by_id(id_carrito)
    dataset.where(id_carrito: id_carrito)
  end

  def insert(a_carrito)
    internal_id = dataset.insert(insert_changeset(a_carrito))
    persistir_items(a_carrito, internal_id)
    a_carrito
  end

  def update(a_carrito)
    super
    persistir_items(a_carrito, internal_id_de(a_carrito.id))
  end

  private

  def items_dataset(internal_id)
    DB[:carrito_items]
      .join(:productos, id: :id_producto)
      .where(Sequel[:carrito_items][:id_carrito] => internal_id)
      .select(
        Sequel[:carrito_items][:id_carrito],
        Sequel[:carrito_items][:cantidad],
        Sequel[:productos][:id].as(:id_producto),
        Sequel[:productos][:nombre],
        Sequel[:productos][:precio]
      )
  end

  def internal_id_de(id_carrito)
    dataset.where(id_carrito: id_carrito).get(:id)
  end

  def persistir_items(a_carrito, internal_id)
    DB[:carrito_items].where(id_carrito: internal_id).delete
    a_carrito.productos.each do |item|
      DB[:carrito_items].insert(
        id_carrito: internal_id,
        id_producto: item[:producto].id,
        cantidad: item[:cantidad]
      )
    end
  end
end
