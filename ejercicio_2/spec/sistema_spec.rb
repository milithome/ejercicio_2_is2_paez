require_relative '../dominio/sistema'
require_relative '../dominio/carrito'
require_relative '../dominio/producto'
require_relative '../dominio/promos/dos_por_uno'
require_relative '../dominio/excepciones/producto_duplicado'
require_relative '../dominio/excepciones/precio_invalido'
require_relative '../dominio/excepciones/object_not_found'
require_relative '../dominio/excepciones/carrito_vacio'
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

    it 'lanza CantidadInvalida si la cantidad que se agrega al carrito es negativa' do
      sistema.crear_producto('Gaseosa', 10)
      expect { sistema.agregar_al_carrito(1, 'Gaseosa', -2) }.to raise_error(CantidadInvalida)
    end

    it 'lanza CantidadInvalida si la cantidad que se agrega al carrito es 0' do
      sistema.crear_producto('Gaseosa', 10)
      expect { sistema.agregar_al_carrito(1, 'Gaseosa', 0) }.to raise_error(CantidadInvalida)
    end

    it 'lanza IdInvalido si el id del carrito es menor o igual a 0' do
      sistema.crear_producto('Gaseosa', 10)
      expect { sistema.agregar_al_carrito(0, 'Gaseosa', 2) }.to raise_error(IdInvalido)
    end

    it 'devuelve la cantidad de items en el carrito' do
      sistema.crear_producto('Gaseosa', 10)
      cantidad_de_items = sistema.agregar_al_carrito(1, 'Gaseosa', 3)
      expect(cantidad_de_items).to eq(3)
    end

    it 'acumula productos de distinto tipo en un mismo carrito' do
      sistema.crear_producto('Gaseosa', 10)
      sistema.crear_producto('Fideos', 8)
      sistema.agregar_al_carrito(1, 'Gaseosa', 2)
      cantidad_de_items = sistema.agregar_al_carrito(1, 'Fideos', 3)
      expect(cantidad_de_items).to eq(5)
    end
  end
  describe '#checkout' do
    it 'lanza IdInvalido si el carrito no existe' do
      expect { sistema.checkout_carrito(999, 'efectivo') }.to raise_error(ObjectNotFound)
    end

    it 'lanza MetodoDePagoInvalido si el metodo de pago no existe o es vacio' do
      sistema.crear_producto('Gaseosa', 10)
      sistema.agregar_al_carrito(1, 'Gaseosa', 1)
      expect { sistema.checkout_carrito(1, '') }.to raise_error(MetodoDePagoInvalido)
    end

    it 'lanza CarritoVacio si no hay productos que cobrar' do
      repositorio_carritos.save(Carrito.new(1))
      expect { sistema.checkout_carrito(1, 'efectivo') }.to raise_error(CarritoVacio)
    end

    it 'el método de pago no altera el monto si no hay promos' do
      sistema.crear_producto('Gaseosa', 10)
      sistema.agregar_al_carrito(1, 'Gaseosa', 2)
      monto_a_pagar = sistema.checkout_carrito(1, 'tarjeta')
      expect(monto_a_pagar).to eq(20.0)
    end
  end

  describe '#promos' do
    it 'dar de alta una promo 2x1 queda creada' do
      sistema.crear_producto('Gaseosa', 10)
      promo = sistema.cargar_promo('2x1', 'Gaseosa', 50)
      expect(promo).to eq(DosPorUno.new(50))
      expect(promo.id).to eq(1)
    end

    it 'dar de alta una promo tarjeta queda creada' do
      sistema.crear_producto('Gaseosa', 10)
      promo = sistema.cargar_promo('tarjeta', 'Gaseosa', 70)
      expect(promo).to eq(Tarjeta.new(70))
      expect(promo.id).to eq(1)
    end

    it 'dar de alta una promo fin de semana queda creada' do
      sistema.crear_producto('Gaseosa', 10)
      promo = sistema.cargar_promo('finde', 'Gaseosa', 30)
      expect(promo).to eq(FinDeSemana.new(30))
      expect(promo.id).to eq(1)
    end

    it 'lanza PromocionNoVigente al crear promo que no sea 2x1, Tarjeta o Fin de semana' do
      sistema.crear_producto('Gaseosa', 10)
      expect { sistema.cargar_promo('Efectivo', 'Gaseosa', 50) }.to raise_error(PromocionNoVigente)
    end

    it 'lanza PromoVigente al dar de alta una promo sobre un producto que ya tiene promo' do
      sistema.crear_producto('Gaseosa', 10)
      sistema.cargar_promo('tarjeta', 'Gaseosa', 70)
      expect { sistema.cargar_promo('tarjeta', 'Gaseosa', 70) }.to raise_error(PromoVigente)
    end

    it 'lanza ProductoInexistente al dar de alta promo con producto no dado de alta' do
      expect { sistema.cargar_promo('tarjeta', 'Gaseosa', 70) }.to raise_error(ProductoInexistente)
    end

    it 'lanza DescuentoInvalido no pueden crearse promos con precio negativo' do
      expect { sistema.cargar_promo('tarjeta', 'Gaseosa', -1) }.to raise_error(DescuentoInvalido)
    end

    it 'lanza PromoVigente al no poder crearse mas de una promo sobre el mismo producto' do
      sistema.crear_producto('Yerba', 5)
      sistema.cargar_promo('tarjeta', 'Yerba', 10)
      expect { sistema.cargar_promo('tarjeta', 'Yerba', 20) }.to raise_error(PromoVigente)
    end
  end

  describe '#2x1' do
    it 'no compro dos productos la promo no aplica' do
      sistema.crear_producto('Gaseosa', 10)
      sistema.crear_producto('Cereal', 5)
      sistema.cargar_promo('2x1', 'Gaseosa', 50)
      sistema.agregar_al_carrito(1, 'Cereal', 1)
      monto_a_pagar = sistema.checkout_carrito(1, 'efectivo')
      expect(monto_a_pagar).to eq(5.0)
    end

    it 'un producto de la promo, la promo no aplica' do
      sistema.crear_producto('Gaseosa', 10)
      sistema.cargar_promo('2x1', 'Gaseosa', 50)
      sistema.agregar_al_carrito(1, 'Gaseosa', 1)
      monto_a_pagar = sistema.checkout_carrito(1, 'efectivo')
      expect(monto_a_pagar).to eq(10.0)
    end

    it 'dos productos de la promo pago 1' do
      sistema.crear_producto('Gaseosa', 10)
      sistema.cargar_promo('2x1', 'Gaseosa', 50)
      sistema.agregar_al_carrito(1, 'Gaseosa', 2)
      monto_a_pagar = sistema.checkout_carrito(1, 'efectivo')
      expect(monto_a_pagar).to eq(10.0)
    end

    it 'aplica independiente del modo de pago' do
      sistema.crear_producto('Gaseosa', 10)
      sistema.cargar_promo('2x1', 'Gaseosa', 50)
      sistema.agregar_al_carrito(1, 'Gaseosa', 2)
      monto_a_pagar = sistema.checkout_carrito(1, 'tarjeta')
      expect(monto_a_pagar).to eq(10.0)
    end

    it 'aplica solamente sobre los producto de la promo' do
      sistema.crear_producto('Gaseosa', 10)
      sistema.crear_producto('Hamburguesa', 20)
      sistema.crear_producto('Cereal', 5)
      sistema.cargar_promo('2x1', 'Gaseosa', 50)
      sistema.agregar_al_carrito(1, 'Gaseosa', 2)
      sistema.agregar_al_carrito(1, 'Hamburguesa', 2)
      sistema.agregar_al_carrito(1, 'Cereal', 2)
      monto_a_pagar = sistema.checkout_carrito(1, 'tarjeta')
      expect(monto_a_pagar).to eq(60)
    end
  end
  describe '#tarjeta' do
    it 'compro producto que tiene promo tarjeta y pago con tarjeta obtengo descuento' do
      sistema.crear_producto('Gaseosa', 10)
      sistema.cargar_promo('tarjeta', 'Gaseosa', 70)
      sistema.agregar_al_carrito(1, 'Gaseosa', 1)
      monto_a_pagar = sistema.checkout_carrito(1, 'tarjeta')
      expect(monto_a_pagar).to eq(3.0)
    end

    it 'compro producto que tiene promo tarjeta y pago con efectivo No obtengo descuento' do
      sistema.crear_producto('Gaseosa', 10)
      sistema.cargar_promo('tarjeta', 'Gaseosa', 70)
      sistema.agregar_al_carrito(1, 'Gaseosa', 1)
      monto_a_pagar = sistema.checkout_carrito(1, 'efectivo')
      expect(monto_a_pagar).to eq(10.0)
    end

    it 'tengo promo tarjeta sobre un producto y compro otro producto y pago con tarjeta no tengo descuento' do
      sistema.crear_producto('Gaseosa', 10)
      sistema.crear_producto('Cereal', 5)
      sistema.cargar_promo('tarjeta', 'Gaseosa', 50)
      sistema.agregar_al_carrito(1, 'Cereal', 1)
      monto_a_pagar = sistema.checkout_carrito(1, 'tarjeta')
      expect(monto_a_pagar).to eq(5.0)
    end

    describe '#colision_promos' do
      it 'tengo promo tarjetas y 2x1 y pago con efectivo aplica 2x1' do
        sistema.crear_producto('Gaseosa', 10)
        sistema.cargar_promo('tarjeta', 'Gaseosa', 70)
        sistema.cargar_promo('2x1', 'Gaseosa', 50)
        sistema.agregar_al_carrito(1, 'Gaseosa', 2)
        monto_a_pagar = sistema.checkout_carrito(1, 'efectivo')
        expect(monto_a_pagar).to eq(10.0)
      end

      it 'tengo promo tarjetas y 2x1 y pago con tarjeta aplica tarjeta' do
        sistema.crear_producto('Gaseosa', 10)
        sistema.cargar_promo('tarjeta', 'Gaseosa', 70)
        sistema.cargar_promo('2x1', 'Gaseosa', 50)
        sistema.agregar_al_carrito(1, 'Gaseosa', 3)
        monto_a_pagar = sistema.checkout_carrito(1, 'tarjeta')
        expect(monto_a_pagar).to eq(9.0)
      end

      it 'tengo promo 2x1 y tarjeta y pago con tarjeta aplica 2x1' do
        sistema.crear_producto('Gaseosa', 10)
        sistema.cargar_promo('2x1', 'Gaseosa', 50)
        sistema.cargar_promo('tarjeta', 'Gaseosa', 70)
        sistema.agregar_al_carrito(1, 'Gaseosa', 3)
        monto_a_pagar = sistema.checkout_carrito(1, 'tarjeta')
        expect(monto_a_pagar).to eq(20.0)
      end

      xit 'tengo dos promos del mismo sobre el mismo producto aplica la primera' do
        sistema.crear_producto('Gaseosa', 10)
        sistema.cargar_promo('tarjeta', 'Gaseosa', 70)
        sistema.cargar_promo('2x1', 'Gaseosa', 50)
        sistema.agregar_al_carrito(1, 'Gaseosa', 2)
        monto_a_pagar = sistema.checkout_carrito(1, 'tarjeta')
        expect(monto_a_pagar).to eq(6.0)
      end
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
