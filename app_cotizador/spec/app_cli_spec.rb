require 'spec_helper'

describe 'App cli' do

  it 'sin entrada muestra error' do
    resultado = `ruby app_cli.rb`
    expect(resultado.strip).to eq 'error: entrada requerida'
  end

  # TODO: agregar tests de app_cli.rb con entrada válida una vez definida la lógica de cotizar

end
