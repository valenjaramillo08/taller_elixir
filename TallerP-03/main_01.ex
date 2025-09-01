defmodule Main do

  @moduledoc """
  Módulo para calcular el rendimiento de combustible de un vehículo.
  """

  @doc """
  Función principal que ejecuta el flujo del programa:
  1. Solicita el nombre del usuario.
  2. Solicita la distancia recorrida.
  3. Solicita la cantidad de combustible consumido.
  4. Calcula el rendimiento.
  5. Muestra el resultado al usuario.
  """
  def main do
    pedir_texto()
    distancia = pedir_distancia()
    combustible = pedir_combustible()
    rendimiento = calcular_rendimiento(distancia, combustible)
    mostrar_mensaje(rendimiento)
  end

  @doc """
  Solicita el nombre del usuario mediante la función.
  """
  def pedir_texto() do
    "Ingrese su nombre: "
    |> Util.input(:string)
  end

  @doc """
  Solicita la distancia recorrida por el vehículo en kilómetros.
  """
  def pedir_distancia() do
    x = Util.input("Ingrese la distancia que recorrio: ", :float)
    x
  end

  @doc """
  Solicita la cantidad de combustible consumido por el vehículo en litros.
  """
  def pedir_combustible() do
    x = Util.input("Ingrese la cantidad de combustible que consumio: ", :float)
    x
  end

  @doc """
  Calcula el rendimiento de combustible (km por litro) dividiendo la distancia
  entre el combustible consumido.
  """
  def calcular_rendimiento(distancia,combustible)do
    distancia / combustible

  end

  @doc """
  Calcula el rendimiento de combustible.
  """
  def mostrar_mensaje(rendimiento)do
    rendimiento_decimales = Float.round(rendimiento, 2)
    mensaje="El rendimiento de su vehiculo es: $#{rendimiento_decimales} km/l."
    Util.show_message(mensaje)
  end
end
Main.main()
