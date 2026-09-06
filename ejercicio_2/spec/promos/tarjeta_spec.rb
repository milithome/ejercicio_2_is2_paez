require_relative '../../dominio/promos/tarjeta'
require_relative '../../dominio/producto'

describe 'Tarjeta' do
  let(:promo) { Tarjeta.new(70) }
  let(:gaseosa) { Producto.new('Gaseosa', 10, 1) }
  let(:cereal) { Producto.new('Cereal', 5, 2) }

  before do
    promo.productos << gaseosa
  end

  it 'se identifica como tarjeta' do
    expect(promo.nombre).to eq('tarjeta')
  end

  it 'no descuenta si se paga con efectivo' do
    items = [{ producto: gaseosa, cantidad: 1 }]

    expect(promo.aplicar_promo(items, 'efectivo')).to eq(0)
  end

  it 'descuenta el porcentaje de descuento si se paga con tarjeta' do
    items = [{ producto: gaseosa, cantidad: 1 }]

    expect(promo.aplicar_promo(items, 'tarjeta')).to eq(7)
  end

  it 'descuenta sobre todas las unidades del producto de la promo' do
    items = [{ producto: gaseosa, cantidad: 3 }]

    expect(promo.aplicar_promo(items, 'tarjeta')).to eq(21)
  end

  it 'no descuenta sobre productos que no son de la promo' do
    items = [{ producto: cereal, cantidad: 1 }]

    expect(promo.aplicar_promo(items, 'tarjeta')).to eq(0)
  end

  it 'no descuenta si el producto no es de la promo aunque se pague con tarjeta' do
    items = [{ producto: gaseosa, cantidad: 1 }, { producto: cereal, cantidad: 1 }]

    expect(promo.aplicar_promo(items, 'tarjeta')).to eq(7)
  end
end
