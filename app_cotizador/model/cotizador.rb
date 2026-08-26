require_relative 'exception/cotizador_vacio'
require_relative 'vehiculo_factory'
require_relative 'vehiculo'
class Cotizador
  def initialize; end

  def cotizar(texto)
    raise CotizadorVacio if texto.nil? || texto.empty?

    datos = parsear_datos(texto)

    # @type [Vehiculo] vehiculo
    vehiculo = VehiculoFactory.crear(
      datos['tipo'],
      datos['cilindrada'].to_i,
      datos['kilometros'].to_i
    )
    vehiculo.calcular_coeficiente_impositivo_actual.round(2)
  end

  private

  def parsear_datos(texto)
    texto.split(',').map(&:strip).each_slice(2).to_h
  end
end
