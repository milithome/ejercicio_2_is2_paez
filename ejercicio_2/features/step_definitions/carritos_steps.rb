Dado('que tengo un carrito con id {int}') do |id|
  @carrito_id = id
end

Cuando('creo el carrito') do
  @response = Faraday.post(CART_URL, '', 'Content-Type' => 'application/json')
end

Entonces('el carrito queda creado con id {int}') do |id|
  json_response = JSON.parse(@response.body)
  expect(@response.status).to eq(201)
  expect(json_response['id']).to eq(id)
end
