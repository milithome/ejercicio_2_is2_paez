# language: es

Característica: Carrito

  Regla: no pueden agregarse productos no dados de alta

    Escenario: CR1 - Cuando agrego un producto no dado de alta obtengo error
      Dado que tengo un carrito con id 1
      Cuando agrego 2 de "CosaInexistente"
      Entonces entonces obtengo error

  Regla: no pueden agregarse productos vacíos

    Escenario: CR2 - Cuando agrego un producto sin nombre obtengo error
      Dado que tengo un carrito con id 1
      Cuando agrego 2 de ""
      Entonces entonces obtengo error

  Regla: no pueden agregarse cantidades de producto negativas

    Escenario: CR3 - Cuando agrego una cantidad negativa obtengo error
      Dado que tengo un carrito con id 1
      Cuando agrego -3 de "Gaseosa"
      Entonces entonces obtengo error

  Regla: no puede agregarse cantidad de producto igual a 0

    Escenario: CR4 - Cuando agrego una cantidad igual a 0 obtengo error
      Dado que tengo un carrito con id 1
      Cuando agrego 0 de "Gaseosa"
      Entonces entonces obtengo error

  Regla: pueden agregarse productos válidos al carrito

    Escenario: CR5 - Cuando agrego una cantidad válida de un producto dado de alta se agrega correctamente
      Dado el producto "Gaseosa" que cuesta 10
      Dado que tengo un carrito con id 1
      Cuando agrego 2 de "Gaseosa"
      Entonces obtengo la cantidad de items del carrito

  @wip
  Regla: pueden agregarse mas de un tipo de producto valido al carrito

    Escenario: CR6 - Cuando agrego distintos tipos de productos se acumulan sus cantidades en el carrito
      Dado el producto "Gaseosa" que cuesta 10
      Dado el producto "Fideos" que cuesta 8
      Dado que tengo un carrito con id 1
      Cuando agrego 2 de "Gaseosa"
      Cuando agrego 3 de "Fideos"
      Entonces la cantidad de items del carrito es 5

  @wip
  Regla: no puede crearse un carrito con id menor o igual a 0

    Escenario: CR7 - Cuando intento agregar un producto a un carrito con id 0 obtengo error
      Dado el producto "Gaseosa" que cuesta 10
      Dado que tengo un carrito con id 0
      Cuando agrego 2 de "Gaseosa"
      Entonces entonces obtengo error
