Cuando('envio un cuerpo que no es JSON valido al crear un producto') do
  @response = Faraday.post(PRODUCT_URL, 'esto no es json', 'Content-Type' => 'application/json')
end

Cuando('creo un producto con un cuerpo que es una lista') do
  @response = Faraday.post(PRODUCT_URL, '[1, 2, 3]', 'Content-Type' => 'application/json')
end

Cuando('creo el producto {string} sin precio') do |producto|
  @request = {
    "nombre": producto
  }
  @response = Faraday.post(PRODUCT_URL, @request.to_json, 'Content-Type' => 'application/json')
end

Cuando('creo un producto con precio {int} sin nombre') do |precio|
  @request = {
    "precio": precio
  }
  @response = Faraday.post(PRODUCT_URL, @request.to_json, 'Content-Type' => 'application/json')
end

Cuando('creo un producto con precio de texto') do
  @request = {
    "nombre": 'Fideos',
    "precio": 'ocho'
  }
  @response = Faraday.post(PRODUCT_URL, @request.to_json, 'Content-Type' => 'application/json')
end

Cuando('agrego al carrito {int} el producto {string} sin cantidad') do |carrito, producto|
  @request = {
    "carrito": carrito,
    "producto": producto
  }
  @response = Faraday.post(CART_URL, @request.to_json, 'Content-Type' => 'application/json')
end

Cuando('agrego al carrito {int} el producto {string} con cantidad de texto') do |carrito, producto|
  @request = {
    "carrito": carrito,
    "producto": producto,
    "cantidad": 'dos'
  }
  @response = Faraday.post(CART_URL, @request.to_json, 'Content-Type' => 'application/json')
end

Cuando('pago sin indicar el carrito') do
  @request = {
    "metodo_de_pago": 'efectivo'
  }
  @response = Faraday.post(PAY_URL, @request.to_json, 'Content-Type' => 'application/json')
end

Cuando('pago con un metodo de pago numerico') do
  @request = {
    "carrito": CARRITO,
    "metodo_de_pago": 123
  }
  @response = Faraday.post(PAY_URL, @request.to_json, 'Content-Type' => 'application/json')
end

Cuando('la promo Tarjeta para el producto {string} sin descuento') do |producto|
  @request = {
    "nombre": DESCUENTO_TARJETA,
    "producto": producto
  }
  @response = Faraday.post(PROMO_URL, @request.to_json, 'Content-Type' => 'application/json')
end

Cuando('configuro la fecha sin indicar la fecha') do
  @request = {}
  @response = Faraday.post(DATE_URL, @request.to_json, 'Content-Type' => 'application/json')
end
