require_relative '../../dominio/promos/fin_de_semana'
require_relative '../../dominio/proveedor_de_fecha_mock'
require_relative '../../dominio/producto'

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

  it 'se crea con un proveedor de fecha' do
    proveedor_de_fecha = double('proveedor de fecha')

    promo = FinDeSemana.new(30, proveedor_de_fecha)

    expect(promo.proveedor_de_fecha).to eq(proveedor_de_fecha)
  end

  describe '#aplicar_promo' do
    let(:proveedor_de_fecha) { ProveedorDeFechaMock.new }
    let(:promo) { FinDeSemana.new(30, proveedor_de_fecha) }
    let(:gaseosa) { Producto.new('Gaseosa', 10, 1) }

    before do
      promo.productos << gaseosa
    end

    it 'descuenta sobre los productos de la promo siendo sabado' do
      proveedor_de_fecha.configurar_fecha('2020-05-02')
      items = [{ producto: gaseosa, cantidad: 1 }]

      expect(promo.aplicar_promo(items, 'efectivo')).to eq(3)
    end

    it 'descuenta sobre los productos de la promo siendo domingo' do
      proveedor_de_fecha.configurar_fecha('2020-05-03')
      items = [{ producto: gaseosa, cantidad: 1 }]

      expect(promo.aplicar_promo(items, 'efectivo')).to eq(3)
    end

    xit 'no descuenta sobre los productos de la promo un dia de semana' do
      proveedor_de_fecha.configurar_fecha('2020-05-04')
      items = [{ producto: gaseosa, cantidad: 1 }]

      expect(promo.aplicar_promo(items, 'efectivo')).to eq(0)
    end

    xit 'no descuenta sobre los productos ajenos a la promo siendo sabado' do
      proveedor_de_fecha.configurar_fecha('2020-05-02')
      cereal = Producto.new('Cereal', 5, 2)
      items = [{ producto: cereal, cantidad: 1 }]

      expect(promo.aplicar_promo(items, 'efectivo')).to eq(0)
    end
  end
end
