defmodule Util do
  @moduledoc """
  Utility module for displaying messages using Java.
  """

  # ---------------------------
  # Mostrar mensajes con Java
  # ---------------------------
  def show_message(message) when is_binary(message) do
    System.cmd("java", ["-cp", ".", "Mensaje", message])
    :ok
  end

  # -----------------------------------------
  # Pide dato con Java y devuelve string "puro"
  # -----------------------------------------
  def input_data(prompt) when is_binary(prompt) do
    {out, _status} = System.cmd("java", ["-cp", ".", "Mensaje", "input", prompt])
    String.trim(out || "")
  end

  # ----------------------------------------------------------------
  # Lecturas tipadas (manteniendo tu "casteo" con try/rescue igual)
  # Ahora SIEMPRE leen desde Java (no desde IO.gets)
  # ----------------------------------------------------------------

  def input(message, :string) do
    input_data(message)
  end

  def input(message, :integer) do
    try do
      message
      |> input_data()          # <-- usa Java para pedir el dato
      |> String.to_integer()
    rescue
      ArgumentError ->
        IO.puts(:stderr, "Error: Input is not a valid integer.")
        input(message, :integer)  # repregunta
    end
  end

  def input(message, :float) do
    try do
      message
      |> input_data()          # <-- usa Java para pedir el dato
      |> String.to_float()
    rescue
      ArgumentError ->
        IO.puts(:stderr, "Error: Input is not a valid float.")
        input(message, :float)     # repregunta
    end
  end
end
