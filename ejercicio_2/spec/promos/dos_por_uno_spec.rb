require_relative '../../dominio/promos/dos_por_uno'
require_relative '../../dominio/producto'

describe 'DosPorUno' do
  let(:promo) { DosPorUno.new }
  let(:gaseosa) { Producto.new('Gaseosa', 10, 1) }
  let(:cereal) { Producto.new('Cereal', 5, 2) }

  before do
    promo.productos << gaseosa
  end

  it 'se identifica como 2x1' do
    expect(promo.nombre).to eq('2x1')
  end

  it 'se crea con su descuento de la segunda unidad' do
    expect(promo.descuento_sobre_el_total).to eq(50)
  end

  it 'no descuenta si no se compra ningun producto de la promo' do
    items = [{ producto: cereal, cantidad: 1 }]

    expect(promo.aplicar_promo(items, 'efectivo')).to eq(0)
  end

  it 'no descuenta si se compra solo un producto de la promo' do
    items = [{ producto: gaseosa, cantidad: 1 }]

    expect(promo.aplicar_promo(items, 'efectivo')).to eq(0)
  end

  it 'descuenta un producto de cada par de productos de la promo' do
    items = [{ producto: gaseosa, cantidad: 2 }]

    expect(promo.aplicar_promo(items, 'efectivo')).to eq(10)
  end

  it 'descuenta un producto por cada par de unidades impares' do
    items = [{ producto: gaseosa, cantidad: 3 }]

    expect(promo.aplicar_promo(items, 'efectivo')).to eq(10)
  end

  it 'aplica sobre todos los productos de la promo del carrito' do
    items = [{ producto: gaseosa, cantidad: 2 }, { producto: gaseosa, cantidad: 2 }]

    expect(promo.aplicar_promo(items, 'efectivo')).to eq(20)
  end

  it 'no descuenta sobre productos que no son de la promo' do
    items = [{ producto: gaseosa, cantidad: 2 }, { producto: cereal, cantidad: 4 }]

    expect(promo.aplicar_promo(items, 'efectivo')).to eq(10)
  end

  it 'descuenta independiente del metodo de pago' do
    items = [{ producto: gaseosa, cantidad: 2 }]

    expect(promo.aplicar_promo(items, 'tarjeta')).to eq(10)
  end
end
