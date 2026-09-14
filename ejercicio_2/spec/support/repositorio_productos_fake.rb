class RepositorioProductosFake
  attr_reader :productos

  def initialize
    @productos = []
    @next_id = 1
  end

  def find_by_nombre(nombre)
    @productos.find { |producto| producto.nombre == nombre }
  end

  def save(producto)
    if producto.id.nil?
      producto.id = @next_id
      @next_id += 1
      @productos << producto
    else
      index = @productos.index { |p| p.id == producto.id }
      @productos[index] = producto if index
    end
    producto
  end

  def delete_all
    @productos.clear
  end

  def all
    @productos.dup
  end
end
