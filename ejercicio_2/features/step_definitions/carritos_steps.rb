Dado('que tengo un carrito con id {int}') do |id|
  @carrito_id = id
end

Cuando('agrego {int} de {string}') do |cantidad, producto|
  @request = {
    "producto": producto,
    "cantidad": cantidad,
    "carrito": @carrito_id
  }
  @response = Faraday.post(CART_URL, @request.to_json, 'Content-Type' => 'application/json')
end

Entonces('obtengo la cantidad de items del carrito') do
  json_response = JSON.parse(@response.body)
  expect(@response.status).to eq(200)
  expect(json_response['cantidad_de_items']).not_to be_nil
end

Entonces('la cantidad de items del carrito es {int}') do |cantidad|
  json_response = JSON.parse(@response.body)
  expect(@response.status).to eq(200)
  expect(json_response['cantidad_de_items']).to eq(cantidad)
end
