# language: es
@wip
Característica: Checkout

  Regla: se cobra la suma de precio por cantidad de los productos del carrito

    Escenario: CO1 - Un carrito con productos sin promos cobra la suma de los precios
      Dado el producto "Gaseosa" que cuesta 10
      Y el producto "Cereal" que cuesta 5
      Cuando compro 1 unidad del producto "Gaseosa"
      Y compro 2 unidades del producto "Cereal"
      Y pago con "efectivo"
      Entonces el monto a pagar es 20.0

  Regla: el método de pago no altera el monto si no hay promos

    Escenario: CO2 - Sin promos, pagar con tarjeta o efectivo da el mismo monto
      Dado el producto "Gaseosa" que cuesta 10
      Cuando compro 2 unidades del producto "Gaseosa"
      Y pago con "tarjeta"
      Entonces el monto a pagar es 20.0

  Regla: no puede cobrarse un carrito vacío

    Escenario: CO3 - El checkout de un carrito sin productos obtiene error
      Dado que tengo un carrito con id 1
      Cuando pago con "efectivo"
      Entonces entonces obtengo error
