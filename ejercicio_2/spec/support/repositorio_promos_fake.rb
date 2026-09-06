class RepositorioPromosFake
  attr_reader :promos

  def initialize
    @promos = []
    @next_id = 1
  end

  def save(promo)
    indice = @promos.index { |p| p.id == promo.id }
    if indice
      @promos[indice] = promo
    else
      @promos << promo
      if promo.id.nil?
        promo.id = @next_id
        @next_id += 1
      end
    end
    promo
  end

  def find_por_nombre_y_producto(nombre_promo, nombre_producto)
    @promos.find do |promo|
      promo.nombre == nombre_promo &&
        promo.productos.any? { |producto| producto.nombre == nombre_producto }
    end
  end

  def find_por_producto(nombre_producto)
    @promos.find do |promo|
      promo.productos.any? { |producto| producto.nombre == nombre_producto }
    end
  end

  def delete_all
    @promos.clear
  end

  def all
    @promos.dup
  end
end
