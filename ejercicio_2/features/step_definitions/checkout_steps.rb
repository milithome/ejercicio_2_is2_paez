CARRITO = 1

Y('pago con {string}') do |metodo_de_pago|
  @request = {
    "metodo_de_pago": metodo_de_pago,
    "carrito": CARRITO
  }
  @response = Faraday.post(PAY_URL, @request.to_json, 'Content-Type' => 'application/json')
  expect(@response.status).to eq(201)
end

Y('pago el carrito {int} con {string}') do |carrito, metodo_de_pago|
  @request = {
    "metodo_de_pago": metodo_de_pago,
    "carrito": carrito
  }
  @response = Faraday.post(PAY_URL, @request.to_json, 'Content-Type' => 'application/json')
end

Y('intento pagar sin método de pago') do
  @request = {
    "carrito": CARRITO
  }
  @response = Faraday.post(PAY_URL, @request.to_json, 'Content-Type' => 'application/json')
end

Y('intento pagar con {string}') do |metodo_de_pago|
  @request = {
    "metodo_de_pago": metodo_de_pago,
    "carrito": CARRITO
  }
  @response = Faraday.post(PAY_URL, @request.to_json, 'Content-Type' => 'application/json')
end

Entonces('el monto a pagar es {float}') do |monto_a_pagar|
  json_response = JSON.parse(@response.body)
  expect(json_response['monto_a_pagar']).to eq(monto_a_pagar)
end
