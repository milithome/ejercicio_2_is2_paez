require_relative 'exception/cotizador_vacio'
require_relative 'vehiculo_factory'
class Cotizador
  def initialize; end

  def cotizar(texto)
    raise CotizadorVacio if texto.nil? || texto.empty?

    datos = texto.split(',').map(&:strip).each_slice(2).to_h

    tipo = datos['tipo']
    cilindrada = datos['cilindrada'].to_i
    kilometros = datos['kilometros'].to_i

    VehiculoFactory.crear(
      tipo,
      cilindrada.to_i,
      kilometros.to_i
    )
  end
end
