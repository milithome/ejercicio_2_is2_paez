require_relative 'exception/cotizador_vacio'
class Cotizador
  def initialize; end

  def cotizar(texto)
    raise CotizadorVacio if texto.nil? || texto.empty?
  end
end
