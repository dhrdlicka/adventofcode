defmodule AdventOfCode.Day1 do
  @doc """
    iex> File.read!("test/day1/input1.txt")
    ...> |> parse()
    [57, 57, 55, 57, 76, 78, 57, 45, 43, 78, 43, 76, 43, 78, 57, 45, 57, 76, 43, 43, 76]
  """
  def parse(input) do
    input
    |> String.split()
    |> Enum.map(&String.to_integer/1)
  end

  @doc """
    iex> File.read!("test/day1/input1.txt")
    ...> |> parse()
    ...> |> part1()
    186276

    iex> File.read!("test/day1/input2.txt")
    ...> |> parse()
    ...> |> part1()
    689672100
  """
  def part1(ids), do: do_it(ids, :desc)

  @doc """
    iex> File.read!("test/day1/input1.txt")
    ...> |> parse()
    ...> |> part2()
    193050

    iex> File.read!("test/day1/input2.txt")
    ...> |> parse()
    ...> |> part2()
    157068288
  """
  def part2(ids), do: do_it(ids, :asc)

  defp do_it(ids, sort) do
    ids
    |> Enum.frequencies()
    |> Enum.sort_by(fn {_id, freq} -> freq end, sort)
    |> Enum.take(3)
    |> Enum.map(fn {id, _freq} -> id end)
    |> Enum.reduce(&Kernel.*/2)
  end
end
