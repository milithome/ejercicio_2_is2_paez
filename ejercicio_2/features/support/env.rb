ENV['APP_MODE']
require 'faraday'
require 'json'
require 'rspec/expectations'
require_relative '../../app'
require 'rspec'
require 'rack/test'
require 'sinatra'

Sequel.extension :migration
Sequel::Migrator.run(DB, 'db/migrations')
RACK_ENV = 'test'.freeze
BASE_URL = 'http://localhost:4567'.freeze
if ENV['BASE_URL']
  BASE_URL = ENV['BASE_URL']
else
  # rubocop:disable Style/MixinUsage
  include Rack::Test::Methods
  # rubocop:enable Style/MixinUsage
  def app
    Sinatra::Application
  end
end

PRODUCT_URL = "#{BASE_URL}/productos".freeze
PROMO_URL = "#{BASE_URL}/promos".freeze
CART_URL = "#{BASE_URL}/carritos".freeze
PAY_URL = "#{BASE_URL}/pagos".freeze
DATE_URL = "#{BASE_URL}/date".freeze
DESCUENTO_2_POR_1 = '2x1'.freeze
DESCUENTO_TARJETA = 'tarjeta'.freeze
DESCUENTO_FIN_DE_SEMANA = 'finde'.freeze
