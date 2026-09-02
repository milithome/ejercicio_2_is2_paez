require_relative './abstract_repository'

class RepositorioProductos < AbstractRepository
  self.table_name = :productos
  self.model_class = 'Producto'

  def find_by_nombre(nombre)
    encontrado = dataset.first(nombre: nombre)
    encontrado.nil? ? nil : load_object(encontrado)
  end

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
