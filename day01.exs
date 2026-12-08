{:ok, input} = :file.read_file("/dev/stdin")

numbers =
  input
  |> :binary.split("\n", [:global])
  |> Enum.reduce(%{}, fn
    "", acc -> acc
    line, acc -> Map.update(acc, :erlang.binary_to_integer(line), 1, &1 + 1)
  end)

solution =
  numbers
  |> Enum.frequencies()
  |> Enum.sort_by(fn {_k, v} -> v end, :asc)
  |> Enum.take(3)
  |> Enum.map(fn {k, _v} -> k end)
  |> Enum.product()

IO.puts(solution)
