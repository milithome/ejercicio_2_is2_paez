class Promo
  attr_reader :descuento_sobre_el_total
  attr_accessor :id

  def initialize(descuento_sobre_el_total, id = nil)
    @descuento_sobre_el_total = descuento_sobre_el_total
    @id = id
  end

  def ==(other)
    other.instance_of?(self.class) && descuento_sobre_el_total == other.descuento_sobre_el_total
  end

  def nombre
    raise NotImplementedError, "#{self.class} debe implementar nombre"
  end
end
