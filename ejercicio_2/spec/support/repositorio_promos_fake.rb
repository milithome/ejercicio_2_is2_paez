class RepositorioPromosFake
  attr_reader :promos

  def initialize
    @promos = []
    @next_id = 1
  end

  def save(promo)
    if promo.id.nil?
      promo.id = @next_id
      @next_id += 1
      @promos << promo
    else
      index = @promos.index { |p| p.id == promo.id }
      @promos[index] = promo if index
    end
    promo
  end

  def delete_all
    @promos.clear
  end

  def all
    @promos.dup
  end
end
