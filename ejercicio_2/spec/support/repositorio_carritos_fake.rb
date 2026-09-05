require_relative '../../dominio/excepciones/object_not_found'

class RepositorioCarritosFake
  def initialize
    @carritos = {}
  end

  def find(id_carrito)
    carrito = @carritos[id_carrito]
    raise ObjectNotFound.new('Carrito', id_carrito) if carrito.nil?

    carrito
  end

  def save(carrito)
    @carritos[carrito.id] = carrito
    carrito
  end

  def delete_all
    @carritos.clear
  end
end
