require_relative 'exception/vehiculo_no_listado'
require_relative 'exception/cilindrada_no_soportada'
class Vehiculo
  def initialize(tipo, cilindrada, _kilometros)
    raise VehiculoNoListado unless %w[auto camion camioneta].include?(tipo)
    raise CilindradaNoSoportada unless [1000, 1600, 2000].include?(cilindrada)
  end
end
