require_relative '../vehiculo'

class Camion < Vehiculo
  def initialize(cilindrada, kilometros)
    super(cilindrada, kilometros)
    @precio_base = 2000
  end
end
