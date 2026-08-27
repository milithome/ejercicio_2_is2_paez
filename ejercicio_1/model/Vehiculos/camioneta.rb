require_relative '../vehiculo'

class Camioneta < Vehiculo
  FACTOR_AJUSTE = 0.3
  def precio_base
    1500
  end

  protected :precio_base
  def calcular_valor_de_mercado_actual(coeficiente_impositivo_actual)
    3 * (coeficiente_impositivo_actual * precio_base) /
      ((@kilometros + @cilindrada) * FACTOR_AJUSTE)
  end
end
