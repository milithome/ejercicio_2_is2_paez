promos
========

[![pipeline status](https://gitlab.com/fiuba-memo2/ejemplos/restapi/badges/main/pipeline.svg)](https://gitlab.com/fiuba-memo2/ejemplos/restapi/commits/main)

Se pide hacer una aplicación (API Rest) para calcular el monto a pagar en una compra de supermercado considerando distintos tipos de descuentos/promociones.

La aplicación debe proveer 4 endpoints:

* alta producto: POST /productos, devuelve status 201 y un json con el id del producto creado
* alta promo: POST /promos, devuelve status 201 y un json con el id de la promo creada
* agregar al carrito: POST /carritos, devuelve 200 y un json con la cantidad_de_items en el carrito
* checkout: POST /pagos, devuelve status 201 y un json con el monto_a_pagar

Adicionalmente para propósitos de testing se requiere un endpoint para resetear el estado de la aplicación y otro para setear la fecha:

* POST /reset
* POST /date


Promociones a implementar:

* Promo 2x1
* Promo tarjeta
* Promo Fin de Semana


Este proyecto está basado en:

* Sinatra (micro framework web) y Sequel (componente de acceso datos)
* PostgreSQL (base de datos relacional)

Por otro lado a nivel desarrollo tiene:

* Pruebas con Gherkin/Cucumber
* Pruebas con Rspec
* Medición de cobertura con SimpleCov
* Verificación de estilos con Rubocop
* Automatización de tareas de Rake

Tareas habituales
-----------------

Inicialmente hay que instalar las dependencias:

    bundle install

Luego para ejecutar test (cucumber + rspec) y linter (rubocop):

    bundle exec rake

Finalmente para ejecutar la aplicación (ejecución de migrations y web):    

    ./start_app.sh

