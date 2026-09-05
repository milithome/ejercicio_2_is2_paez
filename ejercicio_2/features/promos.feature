# language: es

Característica: Promos

  Regla: pueden darse de alta promos válidas

    @wip
    Escenario: P1 - Dar de alta una promo 2x1 queda creada
      Dado el producto "Gaseosa" que cuesta 10
      Cuando la promo DosPorUno para el producto "Gaseosa"
      Entonces la promo queda creada

    @wip
    Escenario: P2 - Dar de alta una promo tarjeta queda creada
      Dado el producto "Gaseosa" que cuesta 10
      Cuando la promo Tarjeta para el producto "Gaseosa" con 70 %
      Entonces la promo queda creada

    @wip
    Escenario: P3 - Dar de alta una promo fin de semana queda creada
      Dado el producto "Gaseosa" que cuesta 10
      Cuando la promo FinDeSemana para el producto "Gaseosa" con 30 %
      Entonces la promo queda creada

  Regla: no puede crearse una promo sobre un producto no dado de alta
    @wip
    Escenario: P4 - Dar de alta una promo de un producto inexistente obtiene error
      Cuando la promo DosPorUno para el producto "CosaInexistente"
      Entonces entonces obtengo error

  Regla: una promo dada de alta persiste
    @wip
    Escenario: P5 - Dar de alta la misma promo sobre el mismo producto obtiene error
      Dado el producto "Gaseosa" que cuesta 10
      Cuando la promo Tarjeta para el producto "Gaseosa" con 70 %
      Y la promo Tarjeta para el producto "Gaseosa" con 70 %
      Entonces entonces obtengo error

  Regla: no pueden crearse promos que no esten vigentes
    @wip
    Escenario: P6 - Dar de alta una promo que no es 2x1, tarjeta ni finde obtiene error
      Dado el producto "Gaseosa" que cuesta 10
      Cuando doy de alta la promo "Efectivo" para el producto "Gaseosa"
      Entonces entonces obtengo error
