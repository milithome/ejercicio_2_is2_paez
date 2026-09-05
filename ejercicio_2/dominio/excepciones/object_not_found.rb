class ObjectNotFound < StandardError
  def initialize(class_name, id)
    super("No se encontró el objeto de clase #{class_name} con id #{id}")
  end
end
