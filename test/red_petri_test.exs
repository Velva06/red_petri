defmodule PetriTest do
  use ExUnit.Case

  test "fire transition A" do

    net = PetriPreset.example_net()

    m0 = MapSet.new([:p0])

    m1 = FirePreset.fire(net, m0, :A)

    assert MapSet.equal?(m1, MapSet.new([:p1, :p2]))

  end


  test "enablement with preset representation" do
    net = PetriPreset.example_net()

    m = MapSet.new([:p1,:p2])

    enabled = FirePreset.enablement(net,m)

    assert MapSet.equal?(enabled, MapSet.new([:B,:C,:D]))
  end

  test "enablement second case" do
    net = PetriPreset.example_net()

    m = MapSet.new([:p1,:p4])

    enabled = FirePreset.enablement(net,m)

    assert MapSet.equal?(enabled, MapSet.new([:B]))
  end


end
