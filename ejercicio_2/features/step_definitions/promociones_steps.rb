CARRITO = 1

Dado('el producto {string} que cuesta {int}') do |producto, precio|
  @request = {
    "nombre": producto,
    "precio": precio
  }
  @response = Faraday.post(PRODUCT_URL, @request.to_json, 'Content-Type' => 'application/json')
end

Dado('la promo DosPorUno para el producto {string}') do |producto|
  @request = {
    "nombre": DESCUENTO_2_POR_1,
    "producto": producto
  }
  @response = Faraday.post(PROMO_URL, @request.to_json, 'Content-Type' => 'application/json')
end

Dado('la promo Tarjeta para el producto {string} con {int} %') do |producto, descuento|
  @request = {
    "nombre": DESCUENTO_TARJETA,
    "producto": producto,
    "descuento": descuento
  }
  @response = Faraday.post(PROMO_URL, @request.to_json, 'Content-Type' => 'application/json')
end

Dado('la promo FinDeSemana para el producto {string} con {int} %') do |producto, descuento|
  @request = {
    "nombre": DESCUENTO_FIN_DE_SEMANA,
    "producto": producto,
    "descuento": descuento
  }
  @response = Faraday.post(PROMO_URL, @request.to_json, 'Content-Type' => 'application/json')
end

Cuando('es {string}') do |fecha|
  @request = {
    "fecha": fecha.to_s
  }
  @response = Faraday.post(DATE_URL, @request.to_json, 'Content-Type' => 'application/json')
end

Cuando('compro {int} unidad(es) del producto {string}') do |cantidad, producto|
  @request = {
    "producto": producto,
    "cantidad": cantidad,
    "carrito": CARRITO
  }
  @response = Faraday.post(CART_URL, @request.to_json, 'Content-Type' => 'application/json')
  expect(@response.status).to eq(200)
end

Y('pago con {string}') do |payment_mode|
  @request = {
    "metodo_de_pago": payment_mode,
    "carrito": CARRITO
  }
  @response = Faraday.post(PAY_URL, @request.to_json, 'Content-Type' => 'application/json')
  expect(@response.status).to eq(201)
end

Entonces('el monto a pagar es {float}') do |amount_to_pay|
  json_response = JSON.parse(@response.body)
  expect(json_response['monto_a_pagar']).to eq(amount_to_pay)
end
