require_relative './abstract_repository'
require_relative '../dominio/carrito'
require_relative '../dominio/producto'

class RepositorioCarritos < AbstractRepository
  self.table_name = :carritos
  self.model_class = 'Carrito'

  protected

  def insert_changeset(a_carrito)
    super.merge(id: a_carrito.id)
  end

  def load_object(a_hash)
    carrito = Carrito.new(a_hash[:id])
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

  def insert(a_carrito)
    super
    persistir_items(a_carrito)
  end

  def update(a_carrito)
    super
    persistir_items(a_carrito)
  end

  private

  def items_dataset(id_carrito)
    DB[:carrito_items]
      .join(:productos, id: :id_producto)
      .where(Sequel[:carrito_items][:id_carrito] => id_carrito)
      .select(
        Sequel[:carrito_items][:id_carrito],
        Sequel[:carrito_items][:cantidad],
        Sequel[:productos][:id].as(:id_producto),
        Sequel[:productos][:nombre],
        Sequel[:productos][:precio]
      )
  end

  def persistir_items(a_carrito)
    DB[:carrito_items].where(id_carrito: a_carrito.id).delete
    a_carrito.productos.each do |item|
      DB[:carrito_items].insert(
        id_carrito: a_carrito.id,
        id_producto: item[:producto].id,
        cantidad: item[:cantidad]
      )
    end
  end
end
