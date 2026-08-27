require_relative 'exception/cotizador_vacio'
require_relative 'vehiculo_factory'
require_relative 'vehiculo'
require_relative 'cotizacion'
class Cotizador
  def initialize; end

  def cotizar(texto)
    raise CotizadorVacio if texto.nil? || texto.empty?

    datos = parsear_datos(texto)

    vehiculo = VehiculoFactory.crear(
      datos['tipo'],
      datos['cilindrada'].to_i,
      datos['kilometros'].to_i
    )

    ci = vehiculo.calcular_coeficiente_impositivo_actual

    vm = vehiculo.calcular_valor_de_mercado_actual(ci)

    Cotizacion.new(ci, vm)
  end

  private

  def parsear_datos(texto)
    texto.split(',').map(&:strip).each_slice(2).to_h
  end
end
