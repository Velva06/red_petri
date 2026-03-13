defmodule FirePairs do

  def preset(net, t) do
    net.flow
    |> Enum.filter(fn {p,x} -> x == t end)
    |> Enum.map(fn {p,_} -> p end)
  end

  def postset(net, t) do
    net.flow
    |> Enum.filter(fn {x,p} -> x == t end)
    |> Enum.map(fn {_,p} -> p end)
  end

  def enabled?(net, marking, t) do
    pre = preset(net, t)
    Enum.all?(pre, fn p -> MapSet.member?(marking, p) end)
  end

  def fire(net, marking, t) do
    if enabled?(net, marking, t) do

      pre = preset(net, t)
      post = postset(net, t)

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

  def enablement(net, marking) do

    net.transitions
    |> Enum.filter(fn t ->
        enabled?(net, marking, t)
      end)
    |> MapSet.new()

  end

end
