require_relative '../vehiculo'

class Auto < Vehiculo
  def precio_base
    1000
  end

  def calcular_valor_de_mercado_actual(coeficiente_impositivo_actual)
    (coeficiente_impositivo_actual * precio_base) / (1 + 0.001 * @kilometros)
  end
end
