require_relative 'excepciones/cantidad_invalida'
class Carrito
  attr_reader :productos

  def initialize
    @productos = []
  end

  def agregar_producto(producto, cantidad)
    raise CantidadInvalida if cantidad <= 0

    @productos << { producto: producto, cantidad: cantidad }
  end

  def devolver_cantidad_de_items
    @productos.sum { |item| item[:cantidad] }
  end
end
