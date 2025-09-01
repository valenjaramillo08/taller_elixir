defmodule Main do
  @moduledoc """
  Módulo para calcular el salario total de un empleado, incluyendo el pago
  de horas extra, y mostrar el resultado formateado como moneda.
  """

  @horas_mes 168

  @doc """
  Flujo del programa:
  1. Solicita el nombre del empleado.
  2. Solicita la cantidad de horas extra trabajadas.
  3. Solicita el salario base mensual.
  4. Calcula el salario total con horas extra incluidas.
  5. Da formato numérico al resultado.
  6. Muestra el salario total en pantalla.
  """
  def main() do
    nombre       = pedir_nombre_empleado()
    horas_extra  = pedir_cantidad_horas_extra()
    salario_base = ingresar_salario_base()

    salario_total     = calcular_salario(horas_extra, salario_base)
    total_formateado  = format_currency(salario_total)

    Util.show_message("El salario total de #{nombre} es de $#{total_formateado}.")
  end

  @doc """
  Solicita al usuario el nombre del empleado y lo retorna.
  """
  def pedir_nombre_empleado() do
    nombre = Util.input("Ingrese el nombre del empleado: ", :string)
    Util.show_message("Nombre: #{nombre}")
    nombre
  end

  @doc """
  Solicita al usuario la cantidad de horas extra trabajadas y la retorna.
  """
  def pedir_cantidad_horas_extra() do
    horas_extra = Util.input("Ingrese las horas extras trabajadas: ", :integer)
    Util.show_message("Tiene #{horas_extra} horas extra trabajadas")
    horas_extra
  end

  @doc """
  Solicita al usuario el salario base mensual y lo retorna.
  """
  def ingresar_salario_base() do
    salario = Util.input("Ingrese el salario base: ", :float)
    Util.show_message("El salario base es: #{salario}")
    salario
  end

  @doc """
  Calcula el salario total del empleado.

  Fórmula:
  - Se obtiene el valor de la hora dividiendo el salario base entre las horas del mes (`@horas_mes`).
  - Se suman al salario base las horas extra multiplicadas por 1.5 veces el valor de la hora.
  """
  def calcular_salario(horas_extra, salario_base) do
    valor_hora = salario_base / @horas_mes
    salario_base + horas_extra * (1.5 * valor_hora)
  end

  @doc """
  Da formato al número recibido como salario total.

  - Redondea al entero más cercano.
  - Convierte a cadena.
  - Inserta comas cada tres dígitos para separar miles.
  """
  defp format_currency(number) do
    number
    |> Float.round(0)
    |> trunc()
    |> Integer.to_string()
    |> String.replace(~r/\B(?=(\d{3})+(?!\d))/, ",")
  end
end

Main.main()
