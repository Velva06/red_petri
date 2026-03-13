defmodule FirePreset do

  def enabled?(net, marking, t) do
    pre = Map.get(net.preset, t)

    Enum.all?(pre, fn p ->
      MapSet.member?(marking, p)
    end)
  end

  def fire(net, marking, t) do

    if enabled?(net, marking, t) do

      pre = Map.get(net.preset, t)
      post = Map.get(net.postset, t)

      marking =
        Enum.reduce(pre, marking, fn p, acc ->
          MapSet.delete(acc, p)
        end)

      Enum.reduce(post, marking, fn p, acc ->
        MapSet.put(acc, p)
      end)

    else
      {:error, :not_enabled}
    end

  end

  def enablement(net, marking) do

    net.transitions
    |> Enum.filter(fn t ->
         enabled?(net, marking, t)
      end)
    |> MapSet.new()

  end

end
