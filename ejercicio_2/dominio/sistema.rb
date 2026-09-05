require_relative '../persistencia/repositorio_productos'
require_relative 'excepciones/producto_duplicado'
require_relative 'excepciones/precio_invalido'
require_relative 'excepciones/producto_inexistente'
require_relative 'carrito'
require_relative 'excepciones/cantidad_invalida'
class Sistema
  def initialize(repositorio_productos = nil)
    @repositorio_productos = repositorio_productos
  end

  def crear_producto(nombre, precio)
    raise ProductoDuplicado if @repositorio_productos.find_by_nombre(nombre)
    raise PrecioInvalido if precio.negative?

    producto = Producto.new(nombre, precio)
    @repositorio_productos.save(producto)
    producto
  end

  def agregar_al_carrito(id_carrito, nombre_producto, cantidad_producto)
    producto = @repositorio_productos.find_by_nombre(nombre_producto)
    raise ProductoInexistente unless producto

    carrito = Carrito.new(id_carrito)
    carrito.agregar_producto(producto, cantidad_producto)
    carrito.devolver_cantidad_de_items
  end

  def reset
    @repositorio_productos.delete_all
  end
end
