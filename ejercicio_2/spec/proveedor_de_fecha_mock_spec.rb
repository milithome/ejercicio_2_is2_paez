require_relative '../dominio/proveedor_de_fecha_mock'
require 'date'

describe 'ProveedorDeFechaMock' do
  it 'por defecto devuelve la fecha de hoy' do
    allow(Date).to receive(:today).and_return(Date.new(2020, 1, 1))

    expect(ProveedorDeFechaMock.new.hoy).to eq(Date.new(2020, 1, 1))
  end

  it 'hoy devuelve la fecha configurada' do
    proveedor = ProveedorDeFechaMock.new
    proveedor.configurar_fecha('2020-05-02')

    expect(proveedor.hoy).to eq(Date.new(2020, 5, 2))
  end
end