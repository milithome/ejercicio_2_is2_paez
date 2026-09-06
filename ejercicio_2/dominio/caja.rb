require_relative 'excepciones/carrito_vacio'
require_relative 'excepciones/metodo_de_pago_invalido'
class Caja
  def initialize
    @metodos_de_pago_validos = %w[efectivo tarjeta]
  end

  def cobrar_carrito(carrito, promos = [])
    raise CarritoVacio if carrito.productos.empty?

    total = carrito.productos.sum { |item| item[:producto].precio * item[:cantidad] }
    descuento = promos.sum { |promo| promo.aplicar_promo(carrito.productos) }
    total - descuento
  end

  def metodo_de_pago_valido(metodo_de_pago)
    raise MetodoDePagoInvalido unless @metodos_de_pago_validos.include?(metodo_de_pago)
  end
end
