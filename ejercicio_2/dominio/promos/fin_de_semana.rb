require_relative '../promo'
require 'date'

class FinDeSemana < Promo
  attr_reader :proveedor_de_fecha

  def initialize(descuento_sobre_el_total, proveedor_de_fecha = nil)
    super(descuento_sobre_el_total)
    @proveedor_de_fecha = proveedor_de_fecha
  end

  def nombre
    'finde'
  end

  def aplicar_promo(items, _metodo_de_pago)
    return 0 unless fin_de_semana?

    productos_de_la_promo = @productos.map(&:id)
    items.sum do |item|
      if productos_de_la_promo.include?(item[:producto].id)
        (item[:producto].precio * item[:cantidad] * descuento_sobre_el_total) / 100
      else
        0
      end
    end
  end

  private

  def fin_de_semana?
    fecha = @proveedor_de_fecha&.hoy
    fecha&.saturday? || fecha&.sunday?
  end
end
