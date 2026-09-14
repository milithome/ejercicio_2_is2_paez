require_relative '../promo'

class Tarjeta < Promo
  def nombre
    'tarjeta'
  end

  def aplicar_promo(items, metodo_de_pago)
    return 0 unless metodo_de_pago == 'tarjeta'

    productos_de_la_promo = @productos.map(&:id)
    items.sum do |item|
      if productos_de_la_promo.include?(item[:producto].id)
        (item[:producto].precio * item[:cantidad] * descuento_sobre_el_total) / 100
      else
        0
      end
    end
  end
end
