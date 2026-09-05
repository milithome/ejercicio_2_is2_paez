# rubocop:disable all
require 'spec_helper'
require_relative '../config/configuration'
require_relative '../persistencia/repositorio_productos'
require_relative '../persistencia/repositorio_carritos'

RSpec.configure do |config|
  config.before :suite do
    DB = Configuration.db
    Sequel.extension :migration
    logger = Configuration.logger
    db = Configuration.db
    db.loggers << logger
    Sequel::Migrator.run(db, 'db/migrations')
  end

  config.after :each do
    RepositorioCarritos.new.delete_all
    RepositorioProductos.new.delete_all
  end
end
