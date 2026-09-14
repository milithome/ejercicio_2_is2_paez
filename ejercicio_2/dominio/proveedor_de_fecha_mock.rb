require 'date'

class ProveedorDeFechaMock
  def initialize
    @fecha = Date.today
  end

  def configurar_fecha(fecha)
    @fecha = Date.parse(fecha.to_s)
  end

  def hoy
    @fecha
  end
end
