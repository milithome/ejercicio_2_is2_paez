require_relative '../promo'

class DosPorUno < Promo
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
