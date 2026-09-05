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
    (a_hash[:items] || []).each do |item|
      item = item.transform_keys(&:to_sym)
      producto_data = item[:producto].transform_keys(&:to_sym)
      producto = Producto.new(producto_data[:nombre], producto_data[:precio], producto_data[:id])
      carrito.agregar_producto(producto, item[:cantidad])
    end
    carrito
  end

  def changeset(a_carrito)
    {
      items: Sequel.pg_json(
        a_carrito.productos.map do |item|
          {
            producto: {
              nombre: item[:producto].nombre,
              precio: item[:producto].precio,
              id: item[:producto].id
            },
            cantidad: item[:cantidad]
          }
        end
      )
    }
  end
end
