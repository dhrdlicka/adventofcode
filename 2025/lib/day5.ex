defmodule AdventOfCode.Day5 do
  @doc """
  ### Examples

    iex> File.read!("test/day5/input1.txt")
    ...> |> AdventOfCode.Day5.parse()
    {
      [3..5, 10..14, 16..20, 12..18],
      [1, 5, 8, 11, 17, 32]
    }
  """
  def parse(input) do
    [fresh, available] =
      input
      |> String.split("\n\n", trim: true)
      |> Enum.map(&String.split(&1, "\n", trim: true))

    fresh =
      Enum.map(fresh, fn range ->
        [a, b] =
          range
          |> String.split("-")
          |> Enum.map(&String.to_integer/1)
        a..b
      end)

    available = Enum.map(available, &String.to_integer/1)

    {fresh, available}
  end

  @doc """
  ### Examples

    iex> File.read!("test/day5/input1.txt")
    ...> |> AdventOfCode.Day5.parse()
    ...> |> AdventOfCode.Day5.available_fresh_ingredients()
    3

    iex> File.read!("test/day5/input2.txt")
    ...> |> AdventOfCode.Day5.parse()
    ...> |> AdventOfCode.Day5.available_fresh_ingredients()
    770
  """
  def available_fresh_ingredients({fresh, available}) do
    Enum.count(available, fn n -> Enum.any?(fresh, &(n in &1)) end)
  end

  @doc """
  ### Examples

    iex> File.read!("test/day5/input1.txt")
    ...> |> AdventOfCode.Day5.parse()
    ...> |> AdventOfCode.Day5.total_fresh_ingredients()
    14

    iex> File.read!("test/day5/input2.txt")
    ...> |> AdventOfCode.Day5.parse()
    ...> |> AdventOfCode.Day5.total_fresh_ingredients()
    357674099117260
  """
  def total_fresh_ingredients({fresh, _}) do
    fresh
    |> Enum.reduce(MapSet.new(), fn a..b//_, acc ->
      overlaps = Enum.filter(acc, fn x..y//_ -> x in a..b or y in a..b or a in x..y or b in x..y end)

      ax.._//_ = Enum.min_by(overlaps, fn x.._//_ -> x end, fn -> a..b end)
      _..by//_ = Enum.max_by(overlaps, fn _..y//_ -> y end, fn -> a..b end)

      overlaps
      |> Enum.reduce(acc, &MapSet.delete(&2, &1))
      |> MapSet.put(min(a, ax)..max(b, by))
    end)
    |> Enum.map(fn a..b//_ -> b - a + 1 end)
    |> Enum.sum()
  end
end
