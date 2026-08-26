require_relative 'exception/vehiculo_no_listado'
require_relative 'vehiculo'
class VehiculoFactory
  def self.crear(tipo, cilindrada, kilometros)
    raise VehiculoNoListado unless %w[auto camion camioneta].include?(tipo)

    Vehiculo.new(cilindrada, kilometros)
  end
end
