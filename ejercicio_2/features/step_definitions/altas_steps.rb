Cuando('creo el producto {string} que cuesta {int}') do |nombre, precio|
  @response = Faraday.post(PRODUCT_URL, { nombre: nombre, precio: precio }.to_json, 'Content-Type' => 'application/json')
end

Cuando('creo otro producto {string}') do |producto|
  precio_que_no_importa = 10
  @request = {
    "nombre": producto,
    "precio": precio_que_no_importa
  }
  @response = Faraday.post(PRODUCT_URL, @request.to_json, 'Content-Type' => 'application/json')
end

Entonces('entonces obtengo error') do
  expect(@response.status).to eq 400
end

Entonces('el producto queda creado') do
  json = JSON.parse(@response.body)
  expect(@response.status).to eq(201)
  expect(json['id']).not_to be_nil
end
