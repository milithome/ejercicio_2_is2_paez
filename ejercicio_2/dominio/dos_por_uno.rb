class DosPorUno
  attr_reader :descuento_sobre_el_total

  def initialize(descuento_sobre_el_total)
    @descuento_sobre_el_total = descuento_sobre_el_total
  end

  def ==(other)
    other.instance_of?(self.class) && descuento_sobre_el_total == other.descuento_sobre_el_total
  end
end
