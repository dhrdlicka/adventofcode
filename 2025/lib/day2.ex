defmodule AdventOfCode.Day2 do
  @doc """
  ### Examples

      iex> File.read!("test/day2/input1.txt")
      ...> |> AdventOfCode.Day2.parse()
      [
        11..22,
        95..115,
        998..1012,
        1188511880..1188511890,
        222220..222224,
        1698522..1698528,
        446443..446449,
        38593856..38593862,
        565653..565659,
        824824821..824824827,
        2121212118..2121212124
      ]
  """
  def parse(input) do
    input
    |> String.replace(~r/\s+/, "")
    |> String.trim()
    |> String.split(",")
    |> Enum.map(fn range ->
      [x, y] =
        range
        |> String.split("-")
        |> Enum.map(&String.to_integer/1)

      x..y
    end)
  end

  @doc """
  ### Examples

      iex> File.read!("test/day2/input1.txt")
      ...> |> AdventOfCode.Day2.parse()
      ...> |> AdventOfCode.Day2.sum_invalid_ids()
      1227775554

      iex> File.read!("test/day2/input2.txt")
      ...> |> AdventOfCode.Day2.parse()
      ...> |> AdventOfCode.Day2.sum_invalid_ids()
      40398804950
  """
  def sum_invalid_ids(ranges) do
    ranges
    |> Enum.concat()
    |> Enum.filter(fn id ->
      digits = Integer.digits(id)
      {left, right} = Enum.split(digits, div(length(digits), 2))

      left == right
    end)
    |> Enum.sum()
  end

  @doc """
  ### Examples

      iex> File.read!("test/day2/input1.txt")
      ...> |> AdventOfCode.Day2.parse()
      ...> |> AdventOfCode.Day2.sum_more_invalid_ids()
      4174379265

      iex> File.read!("test/day2/input2.txt")
      ...> |> AdventOfCode.Day2.parse()
      ...> |> AdventOfCode.Day2.sum_more_invalid_ids()
      65794984339
  """
  def sum_more_invalid_ids(ranges) do
    ranges
    |> Enum.concat()
    |> Enum.filter(fn id ->
      digits = Integer.digits(id)

      if length(digits) > 1 do
        Enum.any?(1..(digits |> length() |> div(2) |> max(1)), fn i ->
          if rem(length(digits), i) == 0 do
            digits
            |> Enum.chunk_every(i)
            |> Enum.dedup()
            |> length() == 1
          end
        end)
      end
    end)
    |> Enum.sum()
  end
end
