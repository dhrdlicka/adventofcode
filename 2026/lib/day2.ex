defmodule AdventOfCode.Day2 do
  @waypoints ~c"roygbv"

  @doc """
    iex> part1("o")
    1

    iex> part1("r")
    6

    iex> part1("roygbv")
    11

    iex> part1("vbgyor")
    30

    iex> part1("vvvvvv")
    35

    iex> "test/day2/input.txt"
    ...> |> File.read!()
    ...> |> part1()
    3930
  """
  def part1(program) when is_binary(program), do: program |> String.to_charlist() |> part1()

  def part1(program) do
    program
    |> Enum.reduce({List.first(@waypoints), 0}, fn color, {current, distance} -> {color, distance + distance(current, color)} end)
    |> elem(1)
  end

  @doc """
    iex> part2("rybryb")
    ~c"rrbbyy"

    iex> part2("vrvbvg")
    ~c"rvvvbg"

    iex> "groovyyoyo"
    ...> |> part2()
    ...> |> part1()
    55

    iex> "roygbvroygbvroygbv"
    ...> |> part2()
    ...> |> part1()
    103

    iex> "test/day2/input.txt"
    ...> |> File.read!()
    ...> |> part2()
    ...> |> part1()
    6433
  """
  def part2(program) when is_binary(program), do: program |> String.to_charlist() |> part2(List.first(@waypoints), [])

  def part2([], _current, rearranged), do: Enum.reverse(rearranged)

  def part2(colors, current, rearranged) do
    {[color], rest} =
      colors
      |> Enum.sort_by(&distance(current, &1), :desc)
      |> Enum.split(1)

    part2(rest, color, [color | rearranged])
  end

  defp distance(color, new_color) do
    {xs, ys} = Enum.split(@waypoints, Enum.find_index(@waypoints, &(&1 == color)) + 1)
    Enum.find_index(ys ++ xs, &(&1 == new_color)) + 1
  end
end
