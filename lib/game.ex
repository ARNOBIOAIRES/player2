defmodule ExMon.Game do
  use Agent

  def start(computador, player) do
    initial_value = %{
      computer: computador,
      player: player,
      status: :started,
      turn: :player
    }
    Agent.start_link(fn -> initial_value end, name: __MODULE__)
  end

  def info do
    Agent.get(__MODULE__, & &1)
  end

  def update(state) do
    Agent.update(__MODULE__, fn _ -> state end)
  end

  # função para retornar informações do jogador e oura para o turno
  def player, do: Map.get(info(), :player)
  def turn, do: Map.get(info(), :turn)
  def fetch_player(player), do: Map.get(info(), player)
end
