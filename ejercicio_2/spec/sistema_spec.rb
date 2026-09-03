require_relative '../dominio/sistema'
require_relative '../dominio/usuario'
require_relative '../dominio/producto'
require_relative '../dominio/excepciones/producto_duplicado'

describe 'Sistema' do
  let(:repositorio_usuarios) { double('RepositorioUsuarios') }
  let(:repositorio_productos) { double('RepositorioProductos') }
  let(:sistema) { Sistema.new(repositorio_usuarios, repositorio_productos) }

  describe '#crear_usuario' do
    it 'crea y guarda un usuario nuevo' do
      allow(repositorio_usuarios).to receive(:save) { |usuario| usuario.id = 1; usuario }

      usuario = sistema.crear_usuario('milagros@fi.uba.ar')

      expect(usuario.email).to eq('milagros@fi.uba.ar')
      expect(usuario.id).to eq(1)
      expect(repositorio_usuarios).to have_received(:save).with(usuario)
    end
  end

  describe '#usuarios' do
    it 'devuelve todos los usuarios del repositorio' do
      usuarios_esperados = [Usuario.new('a@fi.uba.ar', 1), Usuario.new('b@fi.uba.ar', 2)]
      allow(repositorio_usuarios).to receive(:all).and_return(usuarios_esperados)

      expect(sistema.usuarios).to eq(usuarios_esperados)
    end
  end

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
    it 'limpia usuarios y productos' do
      allow(repositorio_usuarios).to receive(:delete_all)
      allow(repositorio_productos).to receive(:delete_all)

      sistema.reset

      expect(repositorio_usuarios).to have_received(:delete_all)
      expect(repositorio_productos).to have_received(:delete_all)
    end
  end
end
