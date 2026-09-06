require_relative 'excepciones/carrito_vacio'
require_relative 'excepciones/metodo_de_pago_invalido'
class Caja
  def initialize
    @metodos_de_pago_validos = %w[efectivo tarjeta]
  end

  def cobrar_carrito(carrito, metodo_de_pago, promos = [])
    raise CarritoVacio if carrito.productos.empty?

    total = carrito.productos.sum { |item| item[:producto].precio * item[:cantidad] }
    total - descuento_a_aplicar(carrito, metodo_de_pago, promos)
  end

  def metodo_de_pago_valido(metodo_de_pago)
    raise MetodoDePagoInvalido unless @metodos_de_pago_validos.include?(metodo_de_pago)
  end

  private

  def descuento_a_aplicar(carrito, metodo_de_pago, promos)
    promos.each do |promo|
      descuento = promo.aplicar_promo(carrito.productos, metodo_de_pago)
      return descuento if descuento.positive?
    end
    0
  end
end
