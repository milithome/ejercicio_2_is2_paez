require_relative 'excepciones/metodo_de_pago_invalido'
class Caja
  def initialize
    @metodos_de_pago_validos = %w[efectivo tarjeta]
  end

  def metodo_de_pago_valido(metodo_de_pago)
    MetodoDePagoInvalido unless @metodos_de_pago_validos.include?(metodo_de_pago)
  end
end
