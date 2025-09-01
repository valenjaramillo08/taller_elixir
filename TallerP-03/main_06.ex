defmodule Main do
  @moduledoc """
  Módulo para calcular el costo de envío de un paquete según el tipo de envío y el peso.
  """

  @doc """
  Flujo del programa:
  1. Solicita el nombre del cliente.
  2. Solicita el peso del paquete en kilogramos.
  3. Solicita el tipo de envío (Económico, Express, Internacional).
  4. Calcula el costo según el tipo y el peso.
  5. Muestra el resultado al usuario y retorna una tupla {cliente, peso, tipo, costo}.
  """
  def main() do
    cliente = pedir_nombre_cliente()
    peso    = pedir_peso_paquete()
    tipo    = pedir_tipo_envio()

    costo   = calcular_costo(tipo, peso)

    Util.show_message("Cliente #{cliente} - Envío #{tipo} - Peso: #{peso} kg - Costo: $#{costo}")

    {cliente, peso, tipo, costo}
  end

  @doc """
  Solicita al usuario el nombre del cliente.
  """
  def pedir_nombre_cliente() do
    Util.input("Ingrese el nombre del cliente: ", :string)
  end

  @doc """
  Solicita al usuario el peso del paquete en kilogramos.
  """
  def pedir_peso_paquete() do
    Util.input("Ingrese el peso del paquete en kg: ", :float)
  end

  @doc """
  Solicita al usuario el tipo de envío (Económico, Express, Internacional).
  """
  def pedir_tipo_envio() do
    Util.input("Ingrese el tipo de envío (Económico, Express, Internacional): ", :string)
    |> String.trim()
  end

  @doc """
  Calcula el costo del envío según el tipo y el peso.
  Maneja los siguientes casos:
  - Económico: calcula con `if`.
  - Express: calcula con `cond`.
  - Internacional: calcula con `case` y guardas.
  - Tipo inválido: muestra un error, solicita nuevamente el tipo y recalcula.
  """
  def calcular_costo(tipo_envio, peso) do
    case normaliza(tipo_envio) do
      "economico"  -> calcular_economico(peso)
      "express"    -> calcular_express(peso)
      "internacional" -> calcular_internacional(peso)
      _otro ->
        Util.show_message("Tipo inválido. Intenta de nuevo: Económico, Express o Internacional.")
        nuevo_tipo = pedir_tipo_envio()
        calcular_costo(nuevo_tipo, peso)
    end
  end

  @doc """
  Calcula el costo del envío económico.
  """
  defp calcular_economico(peso) do
    if peso > 0 do
      trunc(peso * 5000)
    else
      0
    end
  end

  @doc """
  Calcula el costo del envío express.
  """
  defp calcular_express(peso) do
    cond do
      peso <= 0 -> 0
      true      -> trunc(peso * 8000)
    end
  end

  @doc """
  Calcula el costo del envío internacional usando guardas:
  - Si el peso es menor o igual a 5.0 → 15000 por kilo.
  - Si el peso es mayor a 5.0 → 12000 por kilo.
  """
  defp calcular_internacional(peso) do
    case peso do
      p when p <= 5.0 -> trunc(p * 15000)
      p when p >  5.0 -> trunc(p * 12000)
    end
  end

  @doc """
  Normaliza el texto ingresado eliminando mayúsculas, tildes y diacríticos.
  """
  defp normaliza(s) do
    s
    |> String.downcase()
    |> String.normalize(:nfd)
    |> String.replace(~r/\p{Mn}/u, "")
  end
end

Main.main()
