require_relative 'exception/cilindrada_no_soportada'
require_relative 'exception/kilometraje_no_soportado'
class Vehiculo
  def initialize(cilindrada, kilometros)
    raise CilindradaNoSoportada unless [1000, 1600, 2000].include?(cilindrada)
    raise KilometrajeNoSoportado if kilometros.negative?

    @cilindrada = cilindrada
    @kilometros = kilometros
  end

  def precio_base
    raise NotImplementedError, "#{self.class} debe implementar #precio_base"
  end

  def calcular_coeficiente_impositivo_actual
    (precio_base * @cilindrada) / 1_000_000
  end

  def calcular_valor_de_mercado_actual(coeficiente_impositivo_actual)
    (coeficiente_impositivo_actual * precio_base) / (1 + 0.001 * @kilometros)
  end
end
