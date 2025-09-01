defmodule Main do
   @moduledoc """
  Módulo Main para convertir temperaturas de Celsius a Fahrenheit y Kelvin.
  """
  @doc """
  Flujo del programa:
  1. Solicita el nombre del usuario.
  2. Solicita la temperatura en grados Celsius.
  3. Convierte la temperatura a Fahrenheit y Kelvin.
  4. Muestra el resultado al usuario en una ventana.
  """
  def main do
    nombre = pedir_texto()
    temperatura = pedir_temperatura()
    fahrenheit = convertir_temperatura_fahrenheit(temperatura)
    kelvin = convertir_temperatura_kelvin(temperatura)
    mostrar_mensaje(nombre,fahrenheit,kelvin)
  end

  @doc """
  Solicita al usuario que ingrese su nombre.
  Retorna un string con el nombre.
  """
  def pedir_texto() do
    Util.input("Ingrese su nombre: ", :string)
  end

  @doc """
  Solicita al usuario la temperatura en grados Celsius.
  """
  def pedir_temperatura() do
    x = Util.input("Ingrese la temperatura en °C: ", :float)
    x
  end

  @doc """
  Convierte una temperatura de Celsius a Fahrenheit.
  """
  def convertir_temperatura_fahrenheit(temperatura)do
    (temperatura * 9/5) + 32
  end

  @doc """
  Convierte una temperatura de Celsius a Kelvin.
  """
  def convertir_temperatura_kelvin(temperatura)do
     temperatura + 273.15
  end

  @doc """
  Muestra en una ventana el resultado de la conversión de temperaturas.
  Redondea a 1 decimal los valores de Fahrenheit y Kelvin.
  """
  def mostrar_mensaje(nombre,fahrenheit,kelvin)do
    f = Float.round(fahrenheit, 1)
    k = Float.round(kelvin, 1)

    mensaje = "#{nombre}, la temperatura es:\n- #{f} °F\n- #{k} K"
    Util.show_message(mensaje)
  end
end
Main.main()
