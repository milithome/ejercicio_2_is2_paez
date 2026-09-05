# language: es

Característica: Checkout

  @wip
  Regla: se cobra la suma de precio por cantidad de los productos del carrito

    Escenario: CO1 - Un carrito con productos sin promos cobra la suma de los precios
      Dado el producto "Gaseosa" que cuesta 10
      Y el producto "Cereal" que cuesta 5
      Cuando compro 1 unidad del producto "Gaseosa"
      Y compro 2 unidades del producto "Cereal"
      Y pago con "efectivo"
      Entonces el monto a pagar es 20.0

  @wip
  Regla: el método de pago no altera el monto si no hay promos

    Escenario: CO2 - Sin promos, pagar con tarjeta o efectivo da el mismo monto
      Dado el producto "Gaseosa" que cuesta 10
      Cuando compro 2 unidades del producto "Gaseosa"
      Y pago con "tarjeta"
      Entonces el monto a pagar es 20.0

  @wip
  Regla: no puede cobrarse un carrito vacío

    Escenario: CO3 - El checkout de un carrito sin productos obtiene error
      Dado que tengo un carrito con id 1
      Cuando pago con "efectivo"
      Entonces entonces obtengo error

  @wip
  Regla: no puede cobrarse un carrito que no existe

    Escenario: CO4 - El checkout de un carrito inexistente obtiene error
      Cuando pago el carrito 999 con "efectivo"
      Entonces entonces obtengo error

  @wip
  Regla: no puede cobrarse sin indicar el método de pago

    Escenario: CO5 - El checkout sin método de pago obtiene error
      Dado el producto "Gaseosa" que cuesta 10
      Cuando compro 1 unidad del producto "Gaseosa"
      Y intento pagar sin método de pago
      Entonces entonces obtengo error

  @wip
  Regla: solo pueden usarse métodos de pago válidos

    Escenario: CO6 - El checkout con un método de pago inválido obtiene error
      Dado el producto "Gaseosa" que cuesta 10
      Cuando compro 1 unidad del producto "Gaseosa"
      Y intento pagar con "mercado"
      Entonces entonces obtengo error
