require_relative '../vehiculo'

class Camion < Vehiculo
  def precio_base
    2000
  end

  protected :precio_base

  def calcular_valor_de_mercado_actual(coeficiente_impositivo_actual)
    (coeficiente_impositivo_actual * precio_base) / ((@kilometros + @cilindrada) * 0.2)
  end
end
