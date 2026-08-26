require_relative 'exception/vehiculo_no_listado'
class Vehiculo
  def initialize(tipo, _cilindrado, _kilometros)
    raise VehiculoNoListado unless %w[auto camion camioneta].include?(tipo)
  end
end
