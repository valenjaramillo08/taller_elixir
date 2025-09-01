defmodule Main do
  @moduledoc """
  Módulo  para registrar vehículos en un peaje y calcular la tarifa a pagar.
  """

  @doc """
  Flujo del programa:
  1. Solicita la placa del vehículo.
  2. Solicita el tipo de vehículo (Carro, Moto o Camión).
  3. Solicita el peso del vehículo en toneladas.
  4. Calcula la tarifa según el tipo y peso.
  5. Muestra el resultado al usuario y retorna una tupla {placa, tipo, tarifa}.
  """
  def main() do
    placa = pedir_placa()
    tipo  = pedir_tipo()
    peso  = pedir_peso()

    tarifa = calcular_tarifa(tipo, peso)

    Util.show_message("Vehículo #{placa} (#{tipo}) debe pagar $#{tarifa}.")

    {placa, tipo, tarifa}
  end

  @doc """
  Solicita al usuario la placa del vehículo.
  """
  def pedir_placa() do
    Util.input("Ingrese la placa del vehículo: ", :string)
  end

 @doc """
  Solicita al usuario el tipo de vehículo (Carro, Moto, Camión).
  """
  def pedir_tipo() do
    Util.input("Ingrese el tipo de vehículo (Carro, Moto, Camión): ", :string)
    |> String.trim()
    |> String.downcase()
  end

  @doc """
  Solicita al usuario el peso del vehículo en toneladas.
  """
  def pedir_peso() do
    Util.input("Ingrese el peso del vehículo en toneladas: ", :float)
  end

  def calcular_tarifa("carro", peso) when peso >= 0, do: 10000
  def calcular_tarifa("moto", peso)  when peso >= 0, do: 5000
  def calcular_tarifa("camion", peso) when peso >= 0, do: 20000 + trunc(peso) * 2000

  @doc """
  Maneja los casos en que el tipo de vehículo ingresado es inválido.
  Muestra un mensaje de error y vuelve a solicitar el tipo.
  """
  def calcular_tarifa(tipo, _peso) do
    Util.show_message("Tipo de vehículo inválido: #{tipo}. Use Carro, Moto o Camión.")
    nuevo_tipo = pedir_tipo()
    calcular_tarifa(nuevo_tipo, 0)
  end
end


Main.main()
