ENV['APP_ENV'] = 'test'
require 'spec_helper'
require_relative '../app_web'
require 'rack/test'
require 'json'

describe 'App web' do
  include Rack::Test::Methods

  def app
    Sinatra::Application
  end

  it 'la raiz responde con un mensaje de bienvenida' do
    get '/'
    expect(last_response.status).to eq 200
    expect(last_response.body).to eq 'cotizador web app'
  end

  it 'Se envia una entrada vacia,deberia mostrar error' do
    get '/cotizar'
    expect(last_response.status).to eq 400
  end

  it 'Se envia un tipo de vehiculo no listado, deberia mostrar error' do
    get '/cotizar?tipo=moto&cilindrada=1000&kilometros=1000'
    expect(last_response.status).to eq 400
  end

  it 'Se envia entrada valida, deberia devolver ci y vm' do
    get '/cotizar?tipo=auto&cilindrada=1000&kilometros=1000'
    expect(last_response.status).to eq 200
    body = JSON.parse(last_response.body)
    expect(body['ci']).to eq 1.0
    expect(body['vm']).to eq 500.0
  end
end
