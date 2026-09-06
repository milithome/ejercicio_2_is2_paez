require_relative '../dominio/carrito'
require_relative '../dominio/producto'
require_relative '../dominio/excepciones/cantidad_invalida'
require_relative '../dominio/excepciones/id_invalido'

describe 'Carrito' do
  let(:producto) { Producto.new('Gaseosa', 10) }

  it 'se crea sin id por defecto' do
    carrito = Carrito.new

    expect(carrito.id).to be_nil
  end

  it 'se puede crear con un id' do
    carrito = Carrito.new(3)

    expect(carrito.id).to eq(3)
  end

  it 'permite asignar el id despues de creado' do
    carrito = Carrito.new

    carrito.id = 5

    expect(carrito.id).to eq(5)
  end

  it 'se crea con una lista de productos vacia' do
    carrito = Carrito.new

    expect(carrito.productos).to be_empty
  end

  it 'lanza IdInvalido si el id es 0' do
    expect { Carrito.new(0) }.to raise_error(IdInvalido)
  end

  it 'lanza IdInvalido si el id es negativo' do
    expect { Carrito.new(-1) }.to raise_error(IdInvalido)
  end

  describe '#agregar_producto' do
    it 'agrega un producto con su cantidad' do
      carrito = Carrito.new

      carrito.agregar_producto(producto, 2)

      expect(carrito.productos).to eq([{ producto: producto, cantidad: 2 }])
    end

    it 'lanza CantidadInvalida si la cantidad es 0' do
      carrito = Carrito.new

      expect { carrito.agregar_producto(producto, 0) }.to raise_error(CantidadInvalida)
    end

    it 'lanza CantidadInvalida si la cantidad es negativa' do
      carrito = Carrito.new

      expect { carrito.agregar_producto(producto, -2) }.to raise_error(CantidadInvalida)
    end

    it 'acumula productos de distinto tipo' do
      carrito = Carrito.new
      otro_producto = Producto.new('Fideos', 8)

      carrito.agregar_producto(producto, 2)
      carrito.agregar_producto(otro_producto, 3)

      expect(carrito.productos.size).to eq(2)
    end
  end

  describe '#devolver_cantidad_de_items' do
    it 'suma las cantidades de los productos del carrito' do
      carrito = Carrito.new
      carrito.agregar_producto(producto, 2)
      carrito.agregar_producto(Producto.new('Fideos', 8), 3)

      expect(carrito.devolver_cantidad_de_items).to eq(5)
    end
  end
end