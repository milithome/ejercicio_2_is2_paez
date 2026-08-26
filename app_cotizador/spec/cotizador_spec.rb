require_relative '../model/cotizador'
require_relative '../model/exception/cotizador_vacio'
require_relative '../model/exception/vehiculo_no_listado'

describe 'Cotizador' do
  let(:cotizador) { Cotizador.new }

  it 'Se quiere cotizar pero se manda "" o nil por parametro, deberia saltar la excepcion CotizadorVacio' do
    expect { cotizador.cotizar("") }.to raise_error(CotizadorVacio)

  end
  it 'Se quiere cotizar un Vehiculo no listado, deberia saltar la excepcion VehiculoNoListado' do
    expect { cotizador.cotizar("tipo,moto,cilindrado,1000,kilometros,1000") }.to raise_error(VehiculoNoListado)
  end
end
