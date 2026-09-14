require 'integration_helper'
require_relative '../../dominio/producto'
require_relative '../../persistencia/repositorio_productos'

describe RepositorioProductos, :integration do
  it 'deberia guardar y asignar id si el producto es nuevo' do
    yerba = Producto.new('Yerba', 6.00)
    described_class.new.save(yerba)
    expect(yerba.id).not_to be_nil
  end

  it 'deberia recuperar todos los productos' do
    repositorio = described_class.new
    cantidad_de_productos_iniciales = repositorio.all.size
    yerba = Producto.new('Yerba', 6.00)
    repositorio.save(yerba)
    expect(repositorio.all.size).to be(cantidad_de_productos_iniciales + 1)
  end

  it 'deberia lanzar error si el id no existe' do
    repositorio = described_class.new
    expect { repositorio.find(-1) }.to raise_error(ObjectNotFound)
  end

  it 'deberia encontrar un producto por nombre' do
    repositorio = described_class.new
    yerba = Producto.new('Yerba', 6.00)
    repositorio.save(yerba)

    encontrado = repositorio.find_by_nombre('Yerba')
    expect(encontrado.precio).to eq(6.00)
  end
end
