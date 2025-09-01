defmodule Main do
  @moduledoc """
  Módulo para calcular el valor total del inventario de un libro
  según la cantidad de unidades y el precio unitario.
  """

  @doc """
  Flujo del programa:
  1. Solicita el título del libro.
  2. Solicita la cantidad de unidades disponibles.
  3. Solicita el precio unitario del libro.
  4. Calcula el valor total del inventario.
  5. Muestra un resumen con los datos ingresados y el valor calculado.
  """
  def main() do
    titulo   = pedir_nombre_libro()
    cantidad = pedir_cantidad_libros()
    precio   = ingresar_precio_por_libro()

    valor_total = calcular_valor_total_inventario(cantidad, precio)

    Util.show_message(
      "El libro '#{titulo}' tiene #{cantidad} unidades. " <>
      "Precio unitario: #{precio}. Valor total del inventario: #{valor_total}"
    )
  end

  @doc """
  Solicita al usuario el título del libro y lo retorna.
  """
  def pedir_nombre_libro() do
    titulo = Util.input_data("Ingrese el titulo del libro: ")
    Util.show_message("Libro: #{titulo}")
    titulo
  end

  @doc """
  Solicita al usuario la cantidad de unidades disponibles y la retorna.
  """
  def pedir_cantidad_libros() do
    cantidad = Util.input("Ingrese la cantidad de unidades disponibles: ", :integer)
    Util.show_message("Tiene #{cantidad} unidades disponibles")
    cantidad
  end

  @doc """
  Solicita al usuario el precio unitario del libro y lo retorna.
  """
  def ingresar_precio_por_libro() do
    precio = Util.input("Ingrese el precio unitario: ", :float)
    Util.show_message("Precio unitario: #{precio}")
    precio
  end

  @doc """
  Calcula el valor total del inventario multiplicando la cantidad de libros
  por el precio unitario.
  """
  def calcular_valor_total_inventario(cantidad, precio) do
    cantidad * precio
  end
end

Main.main()
