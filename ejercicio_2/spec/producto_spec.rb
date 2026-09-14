require_relative '../dominio/producto'

describe 'Producto' do

  it 'se crea con nombre y precio' do
    producto = Producto.new('Gaseosa', 10)

    expect(producto.nombre).to eq('Gaseosa')
    expect(producto.precio).to eq(10)
  end

  it 'se crea sin id por defecto' do
    producto = Producto.new('Gaseosa', 10)

    expect(producto.id).to be_nil
  end

  it 'permite asignar el id despues de creado' do
    producto = Producto.new('Gaseosa', 10)

    producto.id = 5

    expect(producto.id).to eq(5)
  end

  it 'se puede crear con un id inicial' do
    producto = Producto.new('Gaseosa', 10, 7)

    expect(producto.id).to eq(7)
  end
end
