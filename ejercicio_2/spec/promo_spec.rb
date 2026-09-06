require_relative '../dominio/promo'
require_relative '../dominio/promos/dos_por_uno'
require_relative '../dominio/excepciones/descuento_invalido'

describe 'Promo' do
  it 'se crea con descuento sobre el total' do
    promo = Promo.new(50)

    expect(promo.descuento_sobre_el_total).to eq(50)
  end

  it 'se crea sin productos asociados' do
    promo = Promo.new(50)

    expect(promo.productos).to be_empty
  end

  it 'lanza DescuentoInvalido si el descuento es 0' do
    expect { Promo.new(0) }.to raise_error(DescuentoInvalido)
  end

  it 'lanza DescuentoInvalido si el descuento es negativo' do
    expect { Promo.new(-1) }.to raise_error(DescuentoInvalido)
  end

  it 'se crea sin id por defecto' do
    promo = Promo.new(50)

    expect(promo.id).to be_nil
  end

  it 'permite asignar el id despues de creado' do
    promo = Promo.new(50)

    promo.id = 3

    expect(promo.id).to eq(3)
  end

  it 'se puede crear con un id inicial' do
    promo = Promo.new(50, 7)

    expect(promo.id).to eq(7)
  end

  describe '#==' do
    it 'son iguales si son de la misma clase y descuento' do
      expect(DosPorUno.new(50)).to eq(DosPorUno.new(50))
    end

    it 'no son iguales si el descuento difiere' do
      expect(DosPorUno.new(50)).not_to eq(DosPorUno.new(30))
    end

    it 'no son iguales si son de distinta clase' do
      expect(DosPorUno.new(50)).not_to eq(Promo.new(50))
    end
  end

  describe '#nombre' do
    it 'lanza NotImplementedError porque Promo es abstracta' do
      expect { Promo.new(50).nombre }.to raise_error(NotImplementedError)
    end
  end

  describe '#aplicar_promo' do
    it 'lanza NotImplementedError porque Promo es abstracta' do
      expect { Promo.new(50).aplicar_promo([]) }.to raise_error(NotImplementedError)
    end
  end
end