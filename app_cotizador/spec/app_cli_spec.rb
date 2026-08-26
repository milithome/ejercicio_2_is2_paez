require 'spec_helper'

describe 'App cli' do

  it 'sin entrada muestra error' do
    resultado = `ruby app_cli.rb`
    expect(resultado.strip).to eq 'error: entrada requerida'
  end

  it 'con entrada valida imprime ci y vm en formato json' do
    resultado = `ruby app_cli.rb "tipo,auto,cilindrada,1000,kilometros,1000"`
    expect(resultado.strip).to eq '{"ci":1.0,"vm":500.0}'
  end

end
