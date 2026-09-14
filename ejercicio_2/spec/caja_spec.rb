require_relative '../dominio/caja'
require_relative '../dominio/carrito'
require_relative '../dominio/producto'
require_relative '../dominio/promos/dos_por_uno'
require_relative '../dominio/promos/tarjeta'
require_relative '../dominio/excepciones/carrito_vacio'
require_relative '../dominio/excepciones/metodo_de_pago_invalido'

describe 'Caja' do
  let(:caja) { Caja.new }
  let(:gaseosa) { Producto.new('Gaseosa', 10) }
  let(:cereal) { Producto.new('Cereal', 5) }

  describe '#cobrar_carrito' do
    it 'lanza CarritoVacio si el carrito no tiene productos' do
      carrito = Carrito.new(1)

      expect { caja.cobrar_carrito(carrito, 'efectivo') }.to raise_error(CarritoVacio)
    end

    it 'cobra la suma de los precios sin promos' do
      carrito = Carrito.new(1)
      carrito.agregar_producto(gaseosa, 2)
      carrito.agregar_producto(cereal, 1)

      expect(caja.cobrar_carrito(carrito, 'efectivo')).to eq(25.0)
    end

    it 'la promo dos por uno descuenta un producto de cada par' do
      carrito = Carrito.new(1)
      carrito.agregar_producto(gaseosa, 2)
      promo = DosPorUno.new(50)
      promo.productos << gaseosa

      expect(caja.cobrar_carrito(carrito, 'efectivo', [promo])).to eq(10.0)
    end

    it 'la promo tarjeta descuenta solo si se paga con tarjeta' do
      carrito = Carrito.new(1)
      carrito.agregar_producto(gaseosa, 1)
      promo = Tarjeta.new(70)
      promo.productos << gaseosa

      expect(caja.cobrar_carrito(carrito, 'tarjeta', [promo])).to eq(3.0)
      expect(caja.cobrar_carrito(carrito, 'efectivo', [promo])).to eq(10.0)
    end

    it 'aplica solo la primera promo con descuento' do
      carrito = Carrito.new(1)
      carrito.agregar_producto(gaseosa, 2)
      promo_tarjeta = Tarjeta.new(70)
      promo_tarjeta.productos << gaseosa
      promo_2x1 = DosPorUno.new(50)
      promo_2x1.productos << gaseosa

      expect(caja.cobrar_carrito(carrito, 'tarjeta', [promo_tarjeta, promo_2x1])).to eq(6.0)
      expect(caja.cobrar_carrito(carrito, 'tarjeta', [promo_2x1, promo_tarjeta])).to eq(10.0)
    end
  end

  describe '#metodo_de_pago_valido' do
    it 'no lanza si el metodo de pago es efectivo' do
      expect { caja.metodo_de_pago_valido('efectivo') }.not_to raise_error
    end

    it 'no lanza si el metodo de pago es tarjeta' do
      expect { caja.metodo_de_pago_valido('tarjeta') }.not_to raise_error
    end

    it 'lanza MetodoDePagoInvalido si el metodo de pago es invalido' do
      expect { caja.metodo_de_pago_valido('cheque') }.to raise_error(MetodoDePagoInvalido)
    end

    it 'lanza MetodoDePagoInvalido si el metodo de pago es vacio' do
      expect { caja.metodo_de_pago_valido('') }.to raise_error(MetodoDePagoInvalido)
    end
  end
end
