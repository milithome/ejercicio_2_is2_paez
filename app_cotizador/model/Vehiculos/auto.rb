require_relative '../vehiculo'

class Auto < Vehiculo
  def initialize(cilindrada, kilometros)
    super(cilindrada, kilometros)
    @precio_base = 1000
  end
end
