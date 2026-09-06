require_relative '../dominio/promos_factory'
require_relative '../dominio/promos/dos_por_uno'
require_relative '../dominio/promos/tarjeta'
require_relative '../dominio/promos/fin_de_semana'
require_relative '../dominio/excepciones/promocion_no_vigente'

describe 'PromosFactory' do
  let(:factory) { PromosFactory.new }

  it 'crea una promo 2x1 sin descuento' do
    expect(factory.crear('2x1', nil)).to eq(DosPorUno.new)
  end

  it 'crea una promo 2x1' do
    expect(factory.crear('2x1', 50)).to eq(DosPorUno.new)
  end

  it 'crea una promo tarjeta' do
    expect(factory.crear('tarjeta', 70)).to eq(Tarjeta.new(70))
  end

  it 'crea una promo finde' do
    expect(factory.crear('finde', 30)).to eq(FinDeSemana.new(30))
  end

  it 'lanza PromocionNoVigente con un nombre de promo inexistente' do
    expect { factory.crear('Efectivo', 50) }.to raise_error(PromocionNoVigente)
  end
end
