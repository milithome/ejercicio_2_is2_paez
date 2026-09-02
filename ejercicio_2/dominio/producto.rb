class Producto
  attr_reader :nombre, :precio, :updated_on, :created_on
  attr_accessor :id

  def initialize(nombre, precio, id = nil)
    @nombre = nombre
    @precio = precio
    @id = id
  end
end
