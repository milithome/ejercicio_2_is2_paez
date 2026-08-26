require_relative './model/cotizador'
require 'json'

entrada = ARGV[0]

if entrada.nil?
  puts 'error: entrada requerida'
  exit 1
end

begin
  resultado = Cotizador.new.cotizar(entrada)
  puts({ ci: resultado[:ci].to_f, vm: resultado[:vm].to_f }.to_json)
rescue StandardError
  puts 'error: datos de entrada invalidos'
  exit 1
end
