require_relative 'excepciones/cantidad_invalida'
require_relative 'excepciones/id_invalido'
class Carrito
  attr_reader :productos, :created_on, :updated_on
  attr_accessor :id

  def initialize(id = nil)
    raise IdInvalido if !id.nil? && id <= 0

    @id = id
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
