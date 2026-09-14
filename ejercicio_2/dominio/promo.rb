require_relative 'excepciones/descuento_invalido'
class Promo
  attr_reader :descuento_sobre_el_total, :productos, :created_on, :updated_on
  attr_accessor :id

  def initialize(descuento_sobre_el_total, id = nil)
    raise DescuentoInvalido if descuento_sobre_el_total <= 0

    @descuento_sobre_el_total = descuento_sobre_el_total
    @id = id
    @productos = []
  end

  def ==(other)
    other.instance_of?(self.class) && descuento_sobre_el_total == other.descuento_sobre_el_total
  end

  def nombre
    raise NotImplementedError, "#{self.class} debe implementar nombre"
  end

  def aplicar_promo(_items)
    raise NotImplementedError, "#{self.class} debe implementar aplicar_promo"
  end
end
