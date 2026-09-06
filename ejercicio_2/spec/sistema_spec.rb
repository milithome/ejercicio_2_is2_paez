require_relative '../dominio/sistema'
require_relative '../dominio/producto'
require_relative '../dominio/proveedor_de_fecha_mock'
require_relative '../dominio/excepciones/producto_duplicado'
require_relative '../dominio/excepciones/precio_invalido'
require_relative '../dominio/excepciones/object_not_found'
require_relative '../dominio/excepciones/descuento_invalido'
require_relative 'support/repositorio_productos_fake'
require_relative 'support/repositorio_carritos_fake'
require_relative 'support/repositorio_promos_fake'

describe 'Sistema' do
  let(:repositorio_productos) { RepositorioProductosFake.new }
  let(:repositorio_carritos) { RepositorioCarritosFake.new }
  let(:repositorio_promos) { RepositorioPromosFake.new }
  let(:sistema) { Sistema.new(repositorio_productos, repositorio_carritos, repositorio_promos) }

  describe '#crear_producto' do
    it 'crea y guarda un producto cuando el nombre no existe todavia' do
      producto = sistema.crear_producto('Gaseosa', 10)

      expect(producto.nombre).to eq('Gaseosa')
      expect(producto.precio).to eq(10)
      expect(producto.id).to eq(1)
      expect(repositorio_productos.all.size).to eq(1)
    end

    it 'lanza ProductoDuplicado si ya existe un producto con ese nombre' do
      sistema.crear_producto('Gaseosa', 10)

      expect { sistema.crear_producto('Gaseosa', 15) }.to raise_error(ProductoDuplicado)
    end

    it 'no guarda el producto cuando ya existe uno con ese nombre' do
      sistema.crear_producto('Gaseosa', 10)

      expect { sistema.crear_producto('Gaseosa', 15) }.to raise_error(ProductoDuplicado)
      expect(repositorio_productos.all.size).to eq(1)
    end

    it 'lanza PrecioInvalido si el precio es negativo' do
      expect { sistema.crear_producto('Gaseosa', -10) }.to raise_error(PrecioInvalido)
    end
  end

  describe '#agregar_producto' do
    it 'lanza ProductoInexistente si el producto que se agrega al carrito no fue dado de alta previamente' do
      expect { sistema.agregar_al_carrito(1, 'Maracas', 2) }.to raise_error(ProductoInexistente)
    end
  end
  describe '#checkout' do
    it 'lanza IdInvalido si el carrito no existe' do
      expect { sistema.checkout_carrito(999, 'efectivo') }.to raise_error(ObjectNotFound)
    end
  end

  describe '#promos' do
    it 'dar de alta una promo la guarda en el repositorio' do
      sistema.crear_producto('Gaseosa', 10)
      promo = sistema.cargar_promo('2x1', 'Gaseosa', 50)
      expect(promo.id).to eq(1)
      expect(repositorio_promos.all.size).to eq(1)
    end

    it 'crea la promo fin de semana pasándole el proveedor de fecha' do
      proveedor_de_fecha = double('proveedor de fecha')
      sistema = Sistema.new(repositorio_productos, repositorio_carritos, repositorio_promos, proveedor_de_fecha)
      sistema.crear_producto('Gaseosa', 10)

      promo = sistema.cargar_promo('finde', 'Gaseosa', 30)

      expect(promo).to be_a(FinDeSemana)
      expect(promo.proveedor_de_fecha).to eq(proveedor_de_fecha)
    end

    it 'aplica el descuento de la promo fin de semana siendo domingo' do
      proveedor_de_fecha = ProveedorDeFechaMock.new
      proveedor_de_fecha.configurar_fecha('2020-05-03')
      sistema = Sistema.new(repositorio_productos, repositorio_carritos, repositorio_promos, proveedor_de_fecha)
      sistema.crear_producto('Gaseosa', 10)
      sistema.cargar_promo('finde', 'Gaseosa', 30)

      sistema.agregar_al_carrito(1, 'Gaseosa', 1)
      total = sistema.checkout_carrito(1, 'efectivo')

      expect(total).to eq(7.0)
    end

    it 'no aplica el descuento de la promo fin de semana siendo un dia de semana' do
      proveedor_de_fecha = ProveedorDeFechaMock.new
      proveedor_de_fecha.configurar_fecha('2020-05-04')
      sistema = Sistema.new(repositorio_productos, repositorio_carritos, repositorio_promos, proveedor_de_fecha)
      sistema.crear_producto('Gaseosa', 10)
      sistema.cargar_promo('finde', 'Gaseosa', 30)

      sistema.agregar_al_carrito(1, 'Gaseosa', 1)
      total = sistema.checkout_carrito(1, 'efectivo')

      expect(total).to eq(10.0)
    end

    xit 'no aplica el descuento de la promo fin de semana a un producto ajeno a la promo siendo sabado' do
      proveedor_de_fecha = ProveedorDeFechaMock.new
      proveedor_de_fecha.configurar_fecha('2020-05-02')
      sistema = Sistema.new(repositorio_productos, repositorio_carritos, repositorio_promos, proveedor_de_fecha)
      sistema.crear_producto('Gaseosa', 10)
      sistema.crear_producto('Cereal', 5)
      sistema.cargar_promo('finde', 'Gaseosa', 30)

      sistema.agregar_al_carrito(1, 'Cereal', 1)
      total = sistema.checkout_carrito(1, 'efectivo')

      expect(total).to eq(5.0)
    end

    it 'lanza PromoVigente al dar de alta una promo sobre un producto que ya tiene promo' do
      sistema.crear_producto('Gaseosa', 10)
      sistema.cargar_promo('tarjeta', 'Gaseosa', 70)
      expect { sistema.cargar_promo('tarjeta', 'Gaseosa', 70) }.to raise_error(PromoVigente)
    end

    it 'lanza ProductoInexistente al dar de alta promo con producto no dado de alta' do
      expect { sistema.cargar_promo('tarjeta', 'Gaseosa', 70) }.to raise_error(ProductoInexistente)
    end

    it 'lanza PromoVigente al no poder crearse mas de una promo sobre el mismo producto' do
      sistema.crear_producto('Yerba', 5)
      sistema.cargar_promo('tarjeta', 'Yerba', 10)
      expect { sistema.cargar_promo('tarjeta', 'Yerba', 20) }.to raise_error(PromoVigente)
    end
  end

  describe '#reset' do
    it 'limpia productos' do
      sistema.crear_producto('Gaseosa', 10)

      sistema.reset

      expect(repositorio_productos.all).to be_empty
    end
  end
end
