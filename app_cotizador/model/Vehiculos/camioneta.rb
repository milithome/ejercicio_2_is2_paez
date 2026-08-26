require_relative '../vehiculo'

class Camioneta < Vehiculo
  def initialize(cilindrada, kilometros)
    super(cilindrada, kilometros)
    @precio_base = 1500
  end
end
