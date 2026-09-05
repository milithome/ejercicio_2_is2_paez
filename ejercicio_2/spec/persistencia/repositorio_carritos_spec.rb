require 'integration_helper'
require_relative '../../dominio/carrito'
require_relative '../../dominio/producto'
require_relative '../../persistencia/repositorio_carritos'
require_relative '../../persistencia/repositorio_productos'

describe RepositorioCarritos, :integration do
  it 'deberia guardar y recuperar un carrito con sus items' do
    gaseosa = RepositorioProductos.new.save(Producto.new('Gaseosa', 10))
    fideos = RepositorioProductos.new.save(Producto.new('Fideos', 8))

    carrito = Carrito.new(1)
    carrito.agregar_producto(gaseosa, 2)
    carrito.agregar_producto(fideos, 3)
    described_class.new.save(carrito)

    recuperado = described_class.new.find(1)
    expect(recuperado.id).to eq(1)
    expect(recuperado.productos.size).to eq(2)
    expect(recuperado.devolver_cantidad_de_items).to eq(5)
  end

  it 'deberia crear un carrito en la base de datos si su id no existe' do
    gaseosa = RepositorioProductos.new.save(Producto.new('Gaseosa', 10))
    carrito = Carrito.new(99)
    carrito.agregar_producto(gaseosa, 2)
    described_class.new.save(carrito)

    recuperado = described_class.new.find(99)
    expect(recuperado.id).to eq(99)
    expect(recuperado.productos.size).to eq(1)
  end

  it 'deberia actualizar un carrito existente al agregar mas items' do
    repositorio = described_class.new
    gaseosa = RepositorioProductos.new.save(Producto.new('Gaseosa', 10))
    fideos = RepositorioProductos.new.save(Producto.new('Fideos', 8))

    carrito = Carrito.new(1)
    carrito.agregar_producto(gaseosa, 2)
    repositorio.save(carrito)

    carrito.agregar_producto(fideos, 3)
    repositorio.save(carrito)

    recuperado = repositorio.find(1)
    expect(recuperado.devolver_cantidad_de_items).to eq(5)
  end

  it 'no usa el id del carrito como clave primaria en la base de datos' do
    gaseosa = RepositorioProductos.new.save(Producto.new('Gaseosa', 10))
    carrito = Carrito.new(3000)
    carrito.agregar_producto(gaseosa, 2)
    described_class.new.save(carrito)

    fila = DB[:carritos].where(id_carrito: 3000).first
    expect(fila[:id]).not_to eq(3000)
    expect(fila[:id_carrito]).to eq(3000)
  end

  it 'no deberia poder crear un carrito con id menor o igual a 0' do
    expect { Carrito.new(0) }.to raise_error(IdInvalido)
    expect { Carrito.new(-1) }.to raise_error(IdInvalido)
  end
end
