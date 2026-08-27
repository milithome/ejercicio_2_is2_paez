require_relative '../vehiculo'

class Auto < Vehiculo
  FACTOR_DEPRECIACION_POR_KM = 0.001
  def precio_base
    1000
  end

  protected :precio_base

  def calcular_valor_de_mercado_actual(coeficiente_impositivo_actual)
    (coeficiente_impositivo_actual * precio_base) / (1 + FACTOR_DEPRECIACION_POR_KM * @kilometros)
  end
end
