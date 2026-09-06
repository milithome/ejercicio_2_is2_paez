require 'sinatra'
require 'sinatra/json'
require 'sequel'
require 'sinatra/custom_logger'
require_relative './config/configuration'
require_relative './lib/version'
Dir[File.join(__dir__, 'dominio', '*.rb')].each { |file| require file }
Dir[File.join(__dir__, 'persistencia', '*.rb')].each { |file| require file }

CARPETA_VISTAS = 'vistas'.freeze
FILEPATH_RELATIVO_OPENAPI = './openapi.json'.freeze

configure do
  customer_logger = Configuration.logger
  DB = Configuration.db # rubocop:disable  Lint/ConstantDefinitionInBlock
  DB.loggers << customer_logger
  set :logger, customer_logger
  set :default_content_type, :json
  set :environment, ENV['APP_MODE'].to_sym
  set :views, File.join(__dir__, CARPETA_VISTAS)
  proveedor_de_fecha = if ENV['APP_MODE'] == 'test'
                         ProveedorDeFechaMock.new
                       else
                         ProveedorDeFecha.new
                       end
  set :proveedor_de_fecha, proveedor_de_fecha
  set :sistema,
      Sistema.new(
        RepositorioProductos.new,
        RepositorioCarritos.new,
        RepositorioPromos.new(PromosFactory.new(proveedor_de_fecha)),
        proveedor_de_fecha
      )
  customer_logger.info('Iniciando sistema...')
end

def habilitar_cors(response)
  response.headers['Access-Control-Allow-Origin'] = '*'
  response.headers['Access-Control-Allow-Methods'] = 'GET, POST, PUT, DELETE, OPTIONS'
  response.headers['Access-Control-Allow-Headers'] = 'Origin, Content-Type, Accept, Authorization'
end

before do
  habilitar_cors(response)

  if !request.body.nil? && request.body.size.positive?
    request.body.rewind
    @params = JSON.parse(request.body.read, symbolize_names: true)
    unless @params.is_a?(Hash)
      halt 400, { error: 'El cuerpo de la peticion debe ser un objeto JSON' }.to_json
    end
  else
    @params = {}
  end
rescue JSON::ParserError
  halt 400, { error: 'El cuerpo de la peticion no es un JSON valido' }.to_json
end

def sistema
  settings.sistema
end

def requerir_parametros(*parametros)
  faltantes = parametros.reject do |parametro|
    @params.key?(parametro) && !@params[parametro].nil?
  end
  return if faltantes.empty?

  halt 400, { error: "Faltan los parametros: #{faltantes.join(', ')}" }.to_json
end

def requerir_tipos(parametros)
  invalidos = parametros.reject { |parametro, tipo| @params[parametro].is_a?(tipo) }.keys
  return if invalidos.empty?

  halt 400, { error: "Los parametros #{invalidos.join(', ')} no tienen el tipo esperado" }.to_json
end

def requerir_parametros_de_promo
  requerir_parametros(:nombre, :producto)
  requerir_tipos(nombre: String, producto: String)
  return if @params[:nombre] == '2x1'

  requerir_parametros(:descuento)
  requerir_tipos(descuento: Numeric)
end

options '*' do
  habilitar_cors(response)
  200
end

def servir_swagger
  erb :swagger
end

get '/version' do
  json({ version: Version.current })
end

post '/reset' do
  logger.debug('POST /reset')
  sistema.reset
  status 200
end

post '/date' do
  logger.debug("POST /date: #{@params}")
  requerir_parametros(:fecha)
  requerir_tipos(fecha: String)
  settings.proveedor_de_fecha.configurar_fecha(@params[:fecha])
  status 200
end

post '/productos' do
  logger.debug("POST /productos: #{@params}")
  requerir_parametros(:nombre, :precio)
  requerir_tipos(nombre: String, precio: Numeric)
  producto = sistema.crear_producto(@params[:nombre], @params[:precio])
  status 201
  { id: producto.id, nombre: producto.nombre, precio: producto.precio }.to_json
rescue ProductoDuplicado
  status 400
  { error: 'El producto ya existe' }.to_json
rescue PrecioInvalido
  status 400
  { error: 'El precio no puede ser negativo' }.to_json
end

post '/carritos' do
  logger.debug("POST /carritos: #{@params}")
  requerir_parametros(:carrito, :producto, :cantidad)
  requerir_tipos(carrito: Integer, producto: String, cantidad: Integer)
  cantidad_items = sistema.agregar_al_carrito(@params[:carrito],
                                              @params[:producto],
                                              @params[:cantidad])
  status 200
  { cantidad_de_items: cantidad_items }.to_json
rescue ProductoInexistente
  status 400
  {
    error: 'El producto agregado no existe'
  }.to_json
rescue CantidadInvalida
  status 400
  {
    error: 'La cantidad no puede ser negativa o 0'
  }.to_json
rescue IdInvalido
  status 400
  {
    error: 'El id del carrito no puede ser menor o igual a 0'
  }.to_json
end

post '/pagos' do
  logger.debug("POST /pagos: #{@params}")
  requerir_parametros(:carrito, :metodo_de_pago)
  requerir_tipos(carrito: Integer, metodo_de_pago: String)
  monto_a_pagar = sistema.checkout_carrito(@params[:carrito], @params[:metodo_de_pago])
  status 201
  { monto_a_pagar: monto_a_pagar }.to_json
rescue ObjectNotFound
  status 400
  {
    error: 'El id del carrito no puede ser menor o igual a 0'
  }.to_json
rescue MetodoDePagoInvalido
  status 400
  {
    error: 'El metodo de pago es invalido'
  }.to_json
rescue CarritoVacio
  status 400
  {
    error: 'El carrito no tiene items que cobrar'
  }.to_json
end

post '/promos' do
  logger.debug("POST /promos: #{@params}")
  requerir_parametros_de_promo
  promo = sistema.cargar_promo(@params[:nombre], @params[:producto], @params[:descuento])
  id = promo.id
  status 201
  { id_promo: id }.to_json
rescue PromocionNoVigente
  status 400
  { error: 'La promocion ingresada no se encuentra vigente' }.to_json
rescue ProductoInexistente
  status 400
  { error: 'El producto de la promo no existe' }.to_json
rescue PromoVigente
  status 400
  { error: 'La promo ya se encuentra cargada' }.to_json
rescue DescuentoInvalido
  status 400
  { error: 'El descuento no puede ser menor o igual a 0' }.to_json
end

get '/openapi.json' do
  status 200
  send_file File.join(__dir__, FILEPATH_RELATIVO_OPENAPI)
end

get '/swagger' do
  content_type 'text/html'
  status 200
  servir_swagger
end
