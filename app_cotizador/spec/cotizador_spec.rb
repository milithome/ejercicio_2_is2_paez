require_relative '../model/cotizador'
require_relative '../model/exception/cotizador_vacio'
require_relative '../model/exception/vehiculo_no_listado'
require_relative '../model/exception/cilindrada_no_soportada'

describe 'Cotizador' do
  let(:cotizador) { Cotizador.new }

  it 'Se quiere cotizar pero se manda "" o nil por parametro, deberia saltar la excepcion CotizadorVacio' do
    expect { cotizador.cotizar('') }.to raise_error(CotizadorVacio)

  end
  it 'Se quiere cotizar un Vehiculo no listado, deberia saltar la excepcion VehiculoNoListado' do
    expect { cotizador.cotizar('tipo,moto,cilindrada,1000,kilometros,1000') }.to raise_error(VehiculoNoListado)
  end
  it 'Se quiere cotizar un Vehiculo con un cilindrado invalido, deberia saltar la excepcion CilindradaNoSoportada' do
    expect { cotizador.cotizar('tipo,auto,cilindrada,10,kilometros,1000') }.to raise_error(CilindradaNoSoportada)
  end
  it 'Se quiere cotizar un Vehiculo con un kilometraje invalido, deberia saltar la excepcion KilometrajeNoSoportado' do
    expect { cotizador.cotizar('tipo,auto,cilindrada,1600,kilometros,-20') }.to raise_error(KilometrajeNoSoportado)
  end
  it 'Se quiere cotizar un Vehiculo con datos correctos, deberia generarse correctamente el objeto Vehiculo' do
    resultado = VehiculoFactory.crear('auto', 1600, 10_000)

    expect(resultado).to be_a(Vehiculo)
  end
  it 'Se quiere cotizar un Auto con datos correctos, deberia generarse correctamente el objeto Auto' do
    resultado = VehiculoFactory.crear('auto', 1600, 10_000)

    expect(resultado).to be_a(Auto)
  end
  it 'Se quiere cotizar un Camion con datos correctos, deberia generarse correctamente el objeto Camion' do
    resultado = VehiculoFactory.crear('camion', 1000, 5000)

    expect(resultado).to be_a(Camion)
  end
  it 'Se quiere cotizar un Camioneta con datos correctos, deberia generarse correctamente el objeto Camioneta' do
    resultado = VehiculoFactory.crear('camioneta', 2000, 1000)

    expect(resultado).to be_a(Camioneta)
  end
  it 'Se quiere cotizar un Auto con cilindrada de 2000 y kilometros 1000, deberia devolver un coeficiente impositivo de 2.0' do
    resultado = cotizador.cotizar('tipo,auto,cilindrada,2000,kilometros,1000')

    expect(resultado[:ci]).to eq(2.round(1))
  end
  it 'Se quiere cotizar un Camion con cilindrada de 2000 y kilometros 3500, deberia devolver un coeficiente impositivo de 4.0' do
    resultado = cotizador.cotizar('tipo,camion,cilindrada,2000,kilometros,3500')

    expect(resultado[:ci]).to eq(4.round(1))
  end
  it 'Se quiere cotizar una Camioneta con cilindrada de 2000 y kilometros 3000, deberia devolver un coeficiente impositivo de 3.0' do
    resultado = cotizador.cotizar('tipo,camioneta,cilindrada,2000,kilometros,3500')

    expect(resultado[:ci]).to eq(3.round(1))
  end
  it 'Se quiere cotizar un Auto con cilindrada de 2000 y kilometros 1000, deberia devolver un coeficiente impositivo de 2.0 y un valor de mercado de 1000.0' do
    resultado = cotizador.cotizar('tipo,auto,cilindrada,2000,kilometros,1000')

    expect(resultado[:ci]).to eq(2.round(1))
    expect(resultado[:vm]).to eq(1000.round(1))
  end
  it 'Se quiere cotizar un Camion con cilindrada de 2000 y kilometros 3500, deberia devolver un coeficiente impositivo de 4.0 y un valor de mercado de 7.3' do
    resultado = cotizador.cotizar('tipo,camion,cilindrada,2000,kilometros,3500')

    expect(resultado[:ci]).to eq(4.round(1))
    expect(resultado[:vm]).to eq(7.3)
  end
  it 'Se quiere cotizar una Camioneta cilindrada de 2000 y kilometros 3000, deberia devolver un coeficiente impositivo de 3.0 y un valor de mercado de 9.0' do
    resultado = cotizador.cotizar('tipo,camioneta,cilindrada,2000,kilometros,3000')

    expect(resultado[:ci]).to eq(3.round(1))
    expect(resultado[:vm]).to eq(9.round(1))
  end
  it 'Se calcula valor de mercado actual sin implementar en la subclase, deberia lanzar NotImplementedError' do
    vehiculo = Vehiculo.new(1600, 100)
    expect { vehiculo.calcular_valor_de_mercado_actual(1.0) }.to raise_error(NotImplementedError)
  end
  it 'Se intenta usar precio base sin implementar en la subclase, deberia lanzar NotImplementedError' do
    vehiculo = Vehiculo.new(1600, 100)
    expect { vehiculo.send(:precio_base) }.to raise_error(NotImplementedError)
  end
end
