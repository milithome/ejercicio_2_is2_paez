require_relative 'excepciones/cantidad_invalida'
class Carrito
  attr_reader :productos

  def initialize
    @productos = []
  end

  def agregar_producto(producto, cantidad)
    raise CantidadInvalida if cantidad.negative?

    @productos << { producto: producto, cantidad: cantidad }
  end
end
