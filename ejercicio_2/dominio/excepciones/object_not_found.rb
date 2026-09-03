class ObjectNotFound < StandardError
  def initialize(model_class, id)
    super("#{model_class} con id #{id} no fue encontrado")
  end
end
