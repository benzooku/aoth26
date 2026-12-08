input = "inputs/aoc1.txt"

numbers =
  input
  |> File.read!()
  |> String.split("\n", trim: true)
  |> Enum.map(&String.to_integer/1)

solution =
  numbers
  |> Enum.frequencies()
  |> Enum.sort_by(fn {_k, v} -> v end, :asc)
  |> Enum.take(3)
  |> Enum.map(fn {k, _v} -> k end)
  |> Enum.product()

IO.puts(solution)
