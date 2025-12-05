defmodule AdventOfCode.Day3 do
  @doc """
  ### Examples

    iex> File.read!("test/day3/input1.txt")
    ...> |> AdventOfCode.Day3.parse()
    [
      [9, 8, 7, 6, 5, 4, 3, 2, 1, 1, 1, 1, 1, 1, 1],
      [8, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 9],
      [2, 3, 4, 2, 3, 4, 2, 3, 4, 2, 3, 4, 2, 7, 8],
      [8, 1, 8, 1, 8, 1, 9, 1, 1, 1, 1, 2, 1, 1, 1],
    ]
  """
  def parse(input) do
    input
    |> String.split("\n", trim: true)
    |> Enum.map(&String.to_integer/1)
    |> Enum.map(&Integer.digits/1)
  end

  @doc """
  ### Examples

    iex> File.read!("test/day3/input1.txt")
    ...> |> AdventOfCode.Day3.parse()
    ...> |> AdventOfCode.Day3.total_output_joltage()
    357

    iex> File.read!("test/day3/input2.txt")
    ...> |> AdventOfCode.Day3.parse()
    ...> |> AdventOfCode.Day3.total_output_joltage()
    16812
  """
  def total_output_joltage(banks) do
    banks
    |> Enum.map(fn bank ->
      {x, y} =
        Enum.reduce(bank, {0, 0}, fn
          z, {x, y} when x < y -> {y, z}
          z, {x, y} when y < z -> {x, z}
          _, acc -> acc
        end)

      x * 10 + y
    end)
    |> Enum.sum()
  end

  @doc """
  ### Examples

    iex> File.read!("test/day3/input1.txt")
    ...> |> AdventOfCode.Day3.parse()
    ...> |> AdventOfCode.Day3.total_output_joltage_override()
    3121910778619

    iex> File.read!("test/day3/input2.txt")
    ...> |> AdventOfCode.Day3.parse()
    ...> |> AdventOfCode.Day3.total_output_joltage_override()
    166345822896410
  """
  def total_output_joltage_override(banks) do
    banks
    |> Enum.map(fn bank ->
      bank
      |> Enum.reduce(Enum.map(1..12, fn _ -> 0 end), fn x, acc ->
        acc ++ [x]
        |> Enum.reduce({[], false}, fn
          x, {[y | yt], false} when x > y -> {[x | yt], true}
          x, {ys, shifted?} -> {[x | ys], shifted?}
        end)
        |> elem(0)
        |> Enum.reverse()
        |> Enum.take(12)
      end)
      |> Integer.undigits()
    end)
    |> Enum.sum()
  end
end
