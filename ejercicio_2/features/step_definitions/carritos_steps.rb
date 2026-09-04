Dado('que tengo un carrito con id {int}') do |id|
  @carrito_id = id
end

Cuando('creo el carrito') do
  @response = Faraday.post(CART_URL, '', 'Content-Type' => 'application/json')
end

Cuando('agrego {int} de {string}') do |cantidad, producto|
  @request = {
    "producto": producto,
    "cantidad": cantidad,
    "carrito": @carrito_id
  }
  @response = Faraday.post(CART_URL, @request.to_json, 'Content-Type' => 'application/json')
end

Entonces('el carrito queda creado con id {int}') do |id|
  json_response = JSON.parse(@response.body)
  expect(@response.status).to eq(201)
  expect(json_response['id']).to eq(id)
end

Entonces('me devuelve los productos del carrito') do
  json_response = JSON.parse(@response.body)
  expect(@response.status).to eq(200)
  expect(json_response['productos']).not_to be_nil
end
