defmodule AdventOfCode.Day4 do
  def parse(input) do
    input
    |> String.split("\n", trim: true)
    |> Enum.with_index()
    |> Enum.map(fn {line, y} ->
      line
      |> String.to_charlist()
      |> Enum.with_index()
      |> Enum.map(fn
        {?@, x} -> {{x, y}, true}
        {?., x} -> {{x, y}, false}
      end)
    end)
    |> List.flatten()
    |> Map.new()
  end

  defp accessible_rolls(map) do
    map
    |> Map.keys()
    |> Enum.filter(&Map.get(map, &1, false))
    |> Enum.filter(fn {x, y} ->
      for dx <- -1..1, dy <- -1..1, dx != 0 or dy != 0 do
        {x + dx, y + dy}
      end
      |> Enum.count(&Map.get(map, &1, false)) < 4
    end)
  end

  @doc """
  ### Examples

    iex> File.read!("test/day4/input1.txt")
    ...> |> AdventOfCode.Day4.parse()
    ...> |> AdventOfCode.Day4.currently_removable_rolls()
    13

    iex> File.read!("test/day4/input2.txt")
    ...> |> AdventOfCode.Day4.parse()
    ...> |> AdventOfCode.Day4.currently_removable_rolls()
    1549
  """
  def currently_removable_rolls(map) do
    map
    |> accessible_rolls()
    |> length()
  end

  @doc """
  ### Examples

    iex> File.read!("test/day4/input1.txt")
    ...> |> AdventOfCode.Day4.parse()
    ...> |> AdventOfCode.Day4.all_removable_rolls()
    43

    iex> File.read!("test/day4/input2.txt")
    ...> |> AdventOfCode.Day4.parse()
    ...> |> AdventOfCode.Day4.all_removable_rolls()
    8887
  """
  def all_removable_rolls(map) do
    all_removable_rolls(map, 0)
  end

  defp all_removable_rolls(map, count) do
    accessible = accessible_rolls(map)

    if length(accessible) > 0 do
      accessible
      |> Enum.reduce(map, fn {x, y}, map -> Map.put(map, {x, y}, false) end)
      |> all_removable_rolls(count + length(accessible))
    else
      count
    end
  end
end
