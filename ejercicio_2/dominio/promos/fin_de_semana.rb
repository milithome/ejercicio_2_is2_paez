require_relative '../promo'

class FinDeSemana < Promo
  attr_reader :proveedor_de_fecha

  def initialize(descuento_sobre_el_total, proveedor_de_fecha = nil)
    super(descuento_sobre_el_total)
    @proveedor_de_fecha = proveedor_de_fecha
  end

  def nombre
    'finde'
  end
end
