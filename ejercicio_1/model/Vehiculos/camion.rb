require_relative '../vehiculo'

class Camion < Vehiculo
  FACTOR_AJUSTE = 0.2
  def precio_base
    2000
  end

  protected :precio_base

  def calcular_valor_de_mercado_actual(coeficiente_impositivo_actual)
    (coeficiente_impositivo_actual * precio_base) / ((@kilometros + @cilindrada) * FACTOR_AJUSTE)
  end
end
