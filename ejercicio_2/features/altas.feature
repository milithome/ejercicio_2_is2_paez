# language: es

Característica: Altas

  Regla: pueden crearse productos válidos
    Escenario: AP0 - Cuando doy de alta un producto válido se crea correctamente
      Cuando creo el producto "Fideos" que cuesta 8
      Entonces el producto queda creado

  @wip
  Regla: no pueden crearse productos repetidos

    Escenario: AP1 - Cuando doy de alta un producto repetido obtengo error
      Dado el producto "Gaseosa" que cuesta 10
      Cuando creo otro producto "Gaseosa"
      Entonces entonces obtengo error

    @wip
  Regla: no pueden crearse promos con precio negativo

    Escenario: AP2 - Cuando doy de alta una promo con descuento negativo obtengo error
      Dado el producto "Gaseosa" que cuesta 10
      Cuando la promo Tarjeta para el producto "Gaseosa" con -1 %
      Entonces entonces obtengo error

  @wip
  Regla: no pueden crearse productos con precio negativo

    Escenario: AP3 - Cuando doy de alta un producto con precio negativo obtengo error
      Dado el producto "Gaseosa" que cuesta 10
      Cuando el producto "Gaseosa" que cuesta -10
      Entonces entonces obtengo error

  @wip
  Regla: no pueden crearse mas de una promo sobre el mismo producto

    Escenario: AP4 - Cuando doy de alta una promo del mismo tipo sobre el mismo producto obtengo error
      Dado el producto "Yerba" que cuesta 5
      Cuando la promo Tarjeta para el producto "Yerba" con 10 %
      Y la promo Tarjeta para el producto "Yerba" con 20 %
      Entonces entonces obtengo error
