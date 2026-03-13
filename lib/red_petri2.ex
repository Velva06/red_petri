defmodule PetriPreset do

  defstruct places: [],
            transitions: [],
            preset: %{},
            postset: %{}

  def example_net do
    %PetriPreset{

      places: [:p0, :p1, :p2, :p3, :p4, :p5],

      transitions: [:A, :B, :C, :D, :E],

      preset: %{
        A: [:p0],
        B: [:p1],
        C: [:p2],
        D: [:p1, :p2],
        E: [:p3, :p4]
      },

      postset: %{
        A: [:p1, :p2],
        B: [:p3],
        C: [:p4],
        D: [:p3, :p4],
        E: [:p5]
      }

    }
  end

end
