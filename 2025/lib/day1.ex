defmodule AdventOfCode.Day1 do
  @doc """
  ### Examples

      iex> File.read!("test/day1/input1.txt")
      ...> |> AdventOfCode.Day1.parse()
      [left: 68, left: 30, right: 48, left: 5, right: 60, left: 55, left: 1, left: 99, right: 14, left: 82]
  """
  def parse(input) do
    input
    |> String.split("\n", trim: true)
    |> Enum.map(fn
      "L" <> amount -> {:left, String.to_integer(amount)}
      "R" <> amount -> {:right, String.to_integer(amount)}
    end)
  end

  @doc """
  ### Examples

      iex> File.read!("test/day1/input1.txt")
      ...> |> AdventOfCode.Day1.parse()
      ...> |> AdventOfCode.Day1.password()
      3

      iex> File.read!("test/day1/input2.txt")
      ...> |> AdventOfCode.Day1.parse()
      ...> |> AdventOfCode.Day1.password()
      969
  """
  def password(rotations) do
    {_, counter} =
      rotations
      |> Enum.reduce({50, 0}, fn rotation, {current, counter} ->
        current =
          rotation
          |> case do
            {:left, amount} -> current - amount
            {:right, amount} -> current + amount
          end
          |> rem(100)

        current = if current < 0, do: current + 100, else: current
        counter = if current == 0, do: counter + 1, else: counter

        {current, counter}
      end)

    counter
  end

  @doc """
  ### Examples

      iex> File.read!("test/day1/input1.txt")
      ...> |> AdventOfCode.Day1.parse()
      ...> |> AdventOfCode.Day1.new_password()
      6

      iex> File.read!("test/day1/input2.txt")
      ...> |> AdventOfCode.Day1.parse()
      ...> |> AdventOfCode.Day1.new_password()
      5887
  """
  def new_password(rotations) do
    {_, counter} =
      Enum.reduce(rotations, {50, 0}, fn rotation, {previous, counter} ->
        current =
          rotation
          |> case do
            {:left, amount} -> previous - amount
            {:right, amount} -> previous + amount
          end

        counter =
          case current do
            0 -> counter + 1
            x when x > 0 -> counter + div(x, 100) + if previous < 0, do: 1, else: 0
            x when x < 0 -> counter - div(x, 100) + if previous > 0, do: 1, else: 0
          end

        current = rem(current, 100)
        current = if current < 0, do: current + 100, else: current

        {current, counter}
      end)

    counter
  end
end
