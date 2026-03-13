defmodule PetriPairs do

  defstruct places: [],
            transitions: [],
            flow: []

  def example_net do
    %PetriPairs{
      places: [:p0, :p1, :p2, :p3, :p4, :p5],

      transitions: [:A, :B, :C, :D, :E],

      flow: [
        {:p0, :A},
        {:A, :p1},
        {:A, :p2},
        {:p1, :B},
        {:p1, :D},
        {:p2, :C},
        {:p2, :D},
        {:B, :p3},
        {:C, :p4},
        {:D, :p3},
        {:D, :p4},
        {:p3, :E},
        {:p4, :E},
        {:E, :p5}
      ]
    }
  end

end
