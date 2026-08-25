require_relative './model/cotizador'

entrada = ARGV[0]

if entrada.nil?
  puts 'error: entrada requerida'
  exit 1
end

resultado = Cotizador.new.cotizar(entrada)

puts resultado
