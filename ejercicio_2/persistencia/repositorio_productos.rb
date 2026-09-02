require_relative './abstract_repository'

class RepositorioProductos < AbstractRepository
  self.table_name = :productos
  self.model_class = 'Producto'

  protected

  def load_object(a_hash)
    Producto.new(a_hash[:nombre], a_hash[:precio], a_hash[:id])
  end

  def changeset(producto)
    {
      nombre: producto.nombre,
      precio: producto.precio
    }
  end
end
