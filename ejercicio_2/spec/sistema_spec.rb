require_relative '../dominio/sistema'
require_relative '../dominio/producto'
require_relative '../dominio/excepciones/producto_duplicado'

describe 'Sistema' do
  let(:repositorio_productos) { double('RepositorioProductos') }
  let(:sistema) { Sistema.new(repositorio_productos) }

  describe '#crear_producto' do
    it 'crea y guarda un producto cuando el nombre no existe todavia' do
      allow(repositorio_productos).to receive(:find_by_nombre).with('Gaseosa').and_return(nil)
      allow(repositorio_productos).to receive(:save) { |producto| producto.id = 1; producto }

      producto = sistema.crear_producto('Gaseosa', 10)

      expect(producto.nombre).to eq('Gaseosa')
      expect(producto.precio).to eq(10)
      expect(producto.id).to eq(1)
    end

    it 'lanza ProductoDuplicado si ya existe un producto con ese nombre' do
      producto_existente = Producto.new('Gaseosa', 10, 1)
      allow(repositorio_productos).to receive(:find_by_nombre).with('Gaseosa').and_return(producto_existente)

      expect { sistema.crear_producto('Gaseosa', 15) }.to raise_error(ProductoDuplicado)
    end

    it 'no guarda el producto cuando ya existe uno con ese nombre' do
      producto_existente = Producto.new('Gaseosa', 10, 1)
      allow(repositorio_productos).to receive(:find_by_nombre).with('Gaseosa').and_return(producto_existente)
      allow(repositorio_productos).to receive(:save)

      expect { sistema.crear_producto('Gaseosa', 15) }.to raise_error(ProductoDuplicado)
      expect(repositorio_productos).not_to have_received(:save)
    end
    it 'lanza PrecioInvalido si el precio es negativo' do
      allow(repositorio_productos).to receive(:find_by_nombre).with('Gaseosa').and_return(nil)

      expect { sistema.crear_producto('Gaseosa', -10) }.to raise_error(PrecioInvalido)
    end
  end

  describe '#reset' do
    it 'limpia productos' do
      allow(repositorio_productos).to receive(:delete_all)

      sistema.reset

      expect(repositorio_productos).to have_received(:delete_all)
    end
  end
end
