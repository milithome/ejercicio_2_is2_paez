require_relative 'exception/vehiculo_no_listado'
require_relative 'exception/cilindrada_no_soportada'
require_relative 'exception/kilometraje_no_soportado'
class Vehiculo
  def initialize(tipo, cilindrada, kilometros)
    raise VehiculoNoListado unless %w[auto camion camioneta].include?(tipo)
    raise CilindradaNoSoportada unless [1000, 1600, 2000].include?(cilindrada)
    raise KilometrajeNoSoportado if kilometros.negative?
  end
end
