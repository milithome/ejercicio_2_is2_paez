require_relative 'promos/dos_por_uno'
require_relative 'promos/tarjeta'
require_relative 'promos/fin_de_semana'
require_relative 'excepciones/promocion_no_vigente'

class PromosFactory
  def crear(nombre_promo, descuento_sobre_el_total)
    case nombre_promo
    when '2x1'
      DosPorUno.new(descuento_sobre_el_total)
    when 'tarjeta'
      Tarjeta.new(descuento_sobre_el_total)
    when 'finde'
      FinDeSemana.new(descuento_sobre_el_total)
    else
      raise PromocionNoVigente
    end
  end
end
