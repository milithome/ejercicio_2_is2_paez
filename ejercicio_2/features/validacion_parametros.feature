# language: es

Característica: Validacion de parametros del controller

  Regla: el cuerpo de la peticion debe ser un JSON valido

    Escenario: VP1 - Cuando el cuerpo no es un JSON valido obtengo error
      Cuando envio un cuerpo que no es JSON valido al crear un producto
      Entonces entonces obtengo error

  Regla: el cuerpo de la peticion debe ser un objeto JSON

    Escenario: VP2 - Cuando el cuerpo es un JSON que no es un objeto obtengo error
      Cuando creo un producto con un cuerpo que es una lista
      Entonces entonces obtengo error

  Regla: los parametros requeridos deben estar presentes

    Escenario: VP3 - Cuando creo un producto sin precio obtengo error
      Cuando creo el producto "Fideos" sin precio
      Entonces entonces obtengo error

    Escenario: VP4 - Cuando creo un producto sin nombre obtengo error
      Cuando creo un producto con precio 8 sin nombre
      Entonces entonces obtengo error

    Escenario: VP5 - Cuando agrego un producto al carrito sin cantidad obtengo error
      Dado el producto "Gaseosa" que cuesta 10
      Cuando agrego al carrito 1 el producto "Gaseosa" sin cantidad
      Entonces entonces obtengo error

    Escenario: VP6 - Cuando pago sin indicar el carrito obtengo error
      Dado el producto "Gaseosa" que cuesta 10
      Cuando compro 1 unidad del producto "Gaseosa"
      Cuando pago sin indicar el carrito
      Entonces entonces obtengo error

    Escenario: VP7 - Cuando doy de alta una promo tarjeta sin descuento obtengo error
      Dado el producto "Gaseosa" que cuesta 10
      Cuando la promo Tarjeta para el producto "Gaseosa" sin descuento
      Entonces entonces obtengo error

    Escenario: VP8 - Cuando configuro la fecha sin indicar la fecha obtengo error
      Cuando configuro la fecha sin indicar la fecha
      Entonces entonces obtengo error

  Regla: los parametros deben tener el tipo esperado

    Escenario: VP9 - Cuando creo un producto con precio de texto obtengo error
      Cuando creo un producto con precio de texto
      Entonces entonces obtengo error

    Escenario: VP10 - Cuando agrego una cantidad de texto al carrito obtengo error
      Dado el producto "Gaseosa" que cuesta 10
      Cuando agrego al carrito 1 el producto "Gaseosa" con cantidad de texto
      Entonces entonces obtengo error

    Escenario: VP11 - Cuando pago con un metodo de pago distinto de texto obtengo error
      Dado el producto "Gaseosa" que cuesta 10
      Cuando compro 1 unidad del producto "Gaseosa"
      Cuando pago con un metodo de pago numerico
      Entonces entonces obtengo error