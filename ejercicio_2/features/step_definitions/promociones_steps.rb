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
    "producto": producto,
    "descuento": 50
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

Entonces('la promo queda creada') do
  json = JSON.parse(@response.body)
  expect(@response.status).to eq(201)
  expect(json['id_promo']).not_to be_nil
end

Cuando('doy de alta la promo {string} para el producto {string}') do |promo, producto|
  @request = {
    "nombre": promo,
    "producto": producto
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
    "idCarrito": CARRITO,
    "nombreProducto": producto,
    "cantidadProducto": cantidad
  }
  @response = Faraday.post(CART_URL, @request.to_json, 'Content-Type' => 'application/json')
  expect(@response.status).to eq(200)
end
