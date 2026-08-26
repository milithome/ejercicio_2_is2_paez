require_relative 'exception/cotizador_vacio'
require_relative 'exception/vehiculo_no_listado'
require_relative 'vehiculo'
class Cotizador
  def initialize; end

  def cotizar(texto)
    raise CotizadorVacio if texto.nil? || texto.empty?

    datos = texto.split(',').map(&:strip).each_slice(2).to_h

    tipo = datos['tipo']
    cilindrada = datos['cilindrada'].to_i
    kilometros = datos['kilometros'].to_i

    raise VehiculoNoListado unless %w[auto camion camioneta].include?(tipo)

    Vehiculo.new(cilindrada, kilometros)
  end
end
