require_relative '../promo'

class DosPorUno < Promo
  DESCUENTO_DOS_POR_UNO = 50

  def initialize(id = nil)
    super(DESCUENTO_DOS_POR_UNO, id)
  end

  def nombre
    '2x1'
  end

  def aplicar_promo(items, _metodo_de_pago)
    productos_de_la_promo = @productos.map(&:id)
    items.sum do |item|
      if productos_de_la_promo.include?(item[:producto].id)
        (item[:cantidad] / 2) * item[:producto].precio
      else
        0
      end
    end
  end
end
