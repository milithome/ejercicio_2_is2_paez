ENV['APP_ENV'] = 'test'
require 'spec_helper'
require_relative '../app_web'
require 'rack/test'

describe 'App web' do
  include Rack::Test::Methods

  def app
    Sinatra::Application
  end

  it 'sin entrada muestra error' do
    get '/cotizar?texto='
    expect(last_response.status).to eq 400
  end

  # TODO: agregar tests de /cotizar con entrada válida una vez definida la lógica
end
