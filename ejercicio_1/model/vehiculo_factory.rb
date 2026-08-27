require_relative 'exception/vehiculo_no_listado'
require_relative 'vehiculo'
require_relative './Vehiculos/auto'
require_relative './Vehiculos/camion'
require_relative './Vehiculos/camioneta'
class VehiculoFactory
  CLASES_VEHICULOS = {
    'auto' => Auto,
    'camion' => Camion,
    'camioneta' => Camioneta
  }.freeze
  def self.crear(tipo, cilindrada, kilometros)
    raise VehiculoNoListado unless %w[auto camion camioneta].include?(tipo)

    clase = CLASES_VEHICULOS[tipo]
    clase.new(cilindrada, kilometros)
  end
end
