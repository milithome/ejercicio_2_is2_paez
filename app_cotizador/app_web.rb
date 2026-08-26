require_relative './model/cotizador'
require 'sinatra'
require 'json'

set :bind, '0.0.0.0'

get '/' do
  'cotizador web app'
end

get '/cotizar' do
  content_type :json

  texto = [
    'tipo', params['tipo'],
    'cilindrada', params['cilindrada'],
    'kilometros', params['kilometros']
  ].join(',')

  begin
    resultado = Cotizador.new.cotizar(texto)
    status 200
    { ci: resultado[:ci].to_f, vm: resultado[:vm].to_f }.to_json
  rescue StandardError
    status 400
    { error: 'datos de entrada invalidos' }.to_json
  end
end
