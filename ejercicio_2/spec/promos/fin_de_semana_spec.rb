require_relative '../../dominio/promos/fin_de_semana'

describe 'FinDeSemana' do
  it 'se identifica como finde' do
    promo = FinDeSemana.new(30)

    expect(promo.nombre).to eq('finde')
  end

  it 'se crea con su descuento sobre el total' do
    promo = FinDeSemana.new(30)

    expect(promo.descuento_sobre_el_total).to eq(30)
  end

  it 'es igual a otro FinDeSemana con el mismo descuento' do
    expect(FinDeSemana.new(30)).to eq(FinDeSemana.new(30))
  end

  it 'no es igual a un FinDeSemana con distinto descuento' do
    expect(FinDeSemana.new(30)).not_to eq(FinDeSemana.new(10))
  end

  xit 'se crea con un proveedor de fecha' do
    proveedor_de_fecha = double('proveedor de fecha')

    promo = FinDeSemana.new(30, proveedor_de_fecha)

    expect(promo.proveedor_de_fecha).to eq(proveedor_de_fecha)
  end
end
