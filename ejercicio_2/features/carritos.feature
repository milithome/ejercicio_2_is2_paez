# language: es

Característica: Carrito

  @wip
  Regla: pueden crearse carritos válidos

    Escenario: CR1 - Cuando creo un carrito válido se crea correctamente
      Cuando creo el carrito
      Entonces el carrito queda creado con id 1

  @wip
  Regla: no pueden agregarse productos no dados de alta

    Escenario: CR2 - Cuando agrego un producto no dado de alta obtengo error
      Dado que tengo un carrito con id 1
      Cuando agrego 2 de "CosaInexistente"
      Entonces entonces obtengo error

  @wip
  Regla: no pueden agregarse productos vacíos

    Escenario: CR3 - Cuando agrego un producto sin nombre obtengo error
      Dado que tengo un carrito con id 1
      Cuando agrego 2 de ""
      Entonces entonces obtengo error

  @wip
  Regla: no pueden agregarse cantidades de producto negativas

    Escenario: CR4 - Cuando agrego una cantidad negativa obtengo error
      Dado el carrito con id 1 tiene el producto "Gaseosa" dado de alta
      Y que tengo un carrito con id 1
      Cuando agrego -3 de "Gaseosa"
      Entonces entonces obtengo error

  @wip
  Regla: no puede agregarse cantidad de producto igual a 0

    Escenario: CR5 - Cuando agrego una cantidad igual a 0 obtengo error
      Dado el carrito con id 1 tiene el producto "Gaseosa" dado de alta
      Y que tengo un carrito con id 1
      Cuando agrego 0 de "Gaseosa"
      Entonces entonces obtengo error

  @wip
  Regla: pueden agregarse productos válidos al carrito

    Escenario: CR6 - Cuando agrego una cantidad válida de un producto dado de alta se agrega correctamente
      Dado el carrito con id 1 tiene el producto "Gaseosa" dado de alta
      Y que tengo un carrito con id 1
      Cuando agrego 2 de "Gaseosa"
      Entonces me devuelve los productos del carrito
