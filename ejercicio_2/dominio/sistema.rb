require_relative '../persistencia/repositorio_productos'
require_relative '../persistencia/repositorio_carritos'
require_relative 'excepciones/producto_duplicado'
require_relative 'excepciones/precio_invalido'
require_relative 'excepciones/producto_inexistente'
require_relative 'excepciones/object_not_found'
require_relative 'carrito'
require_relative 'caja'
require_relative 'promos_factory'
require_relative 'proveedor_de_fecha'
require_relative 'excepciones/cantidad_invalida'
require_relative 'excepciones/promo_vigente'
class Sistema
  def initialize(repositorio_productos = nil, repositorio_carritos = nil, repositorio_promos = nil, # rubocop:disable Metrics/ParameterLists
                 proveedor_de_fecha = ProveedorDeFecha.new)
    @repositorio_productos = repositorio_productos
    @repositorio_carritos = repositorio_carritos
    @repositorio_promos = repositorio_promos
    @cobrador_caja = Caja.new
    @id_promos = 0
    @promos_factory = PromosFactory.new(proveedor_de_fecha)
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

    carrito = buscar_o_crear_carrito(id_carrito)
    carrito.agregar_producto(producto, cantidad_producto)
    @repositorio_carritos.save(carrito)
    carrito.devolver_cantidad_de_items
  end

  def checkout_carrito(id_carrito, metodo_de_pago)
    carrito = @repositorio_carritos.find(id_carrito)
    raise ObjectNotFound unless carrito

    @cobrador_caja.metodo_de_pago_valido(metodo_de_pago)
    @cobrador_caja.cobrar_carrito(carrito, metodo_de_pago, @repositorio_promos.all)
  end

  def cargar_promo(nombre_promo, producto_al_que_aplica, descuento_sobre_el_total)
    raise PromoVigente if @repositorio_promos.find_por_nombre_y_producto(nombre_promo,
                                                                         producto_al_que_aplica)

    @id_promos += 1
    promo = @promos_factory.crear(nombre_promo, descuento_sobre_el_total)
    promo.id = @id_promos
    producto = @repositorio_productos.find_by_nombre(producto_al_que_aplica)
    raise ProductoInexistente unless producto

    promo.productos << producto
    @repositorio_promos.save(promo)
    promo
  end

  def reset
    @repositorio_promos.delete_all
    @repositorio_carritos.delete_all
    @repositorio_productos.delete_all
  end

  private

  def buscar_o_crear_carrito(id_carrito)
    @repositorio_carritos.find(id_carrito)
  rescue ObjectNotFound
    Carrito.new(id_carrito)
  end
end
