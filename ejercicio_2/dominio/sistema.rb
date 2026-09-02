class Sistema
  def initialize(repositorio_usuarios, repositorio_productos = nil)
    @repositorio_usuarios = repositorio_usuarios
    @repositorio_productos = repositorio_productos
  end

  def crear_usuario(email)
    usuario = Usuario.new(email)
    @repositorio_usuarios.save(usuario)
    usuario
  end

  def usuarios
    @repositorio_usuarios.all
  end

  def crear_producto(nombre, precio)
    producto = Producto.new(nombre, precio)
    @repositorio_productos.save(producto)
    producto
  end

  def reset
    @repositorio_usuarios.delete_all
    @repositorio_productos.delete_all
  end
end
