require_relative './model/cotizador'
require 'sinatra'

set :bind, '0.0.0.0'

get '/' do
  'cotizador web app'
end

get '/cotizar' do
  texto = params['texto']
  return halt 400, 'entrada invalida' if texto.nil? || texto.empty?

  #Cotizador.new.cotizar(texto)
end

