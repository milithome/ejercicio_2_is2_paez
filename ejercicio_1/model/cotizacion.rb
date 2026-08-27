class Cotizacion
  attr_reader :ci, :vm

  def initialize(coeficiente_impositivo, valor_mercado)
    @ci = coeficiente_impositivo.to_f.round(1)
    @vm = valor_mercado.to_f.round(1)
  end
end
