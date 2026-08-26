require_relative '../model/cotizador'
require_relative '../model/exception/cotizador_vacio'

describe 'Cotizador' do
  let(:cotizador) { Cotizador.new }

  it 'se quiere cotizar pero se manda "" por parametro deberia saltar la excepcion CotizadorVacio' do
    expect { cotizador.cotizar("") }.to raise_error(CotizadorVacio)

  end
end
