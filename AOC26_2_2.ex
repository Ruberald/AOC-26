case File.read("input_2") do
  {:ok, content} ->
    # roygbv * roygbv
    colors = String.graphemes("roygbv") |> Enum.with_index()
    n = length(colors)

    matrix =
      for {row_char, r} <- colors, into: %{} do
        row_map =
          for {col_char, c} <- colors, into: %{} do
            val = Integer.mod(c - r - 1, n) + 1
            {col_char, val}
          end

        {row_char, row_map}
      end

    preferences =
      for {row_char, row_map} <- matrix, into: %{} do
        ordered_cols =
          row_map
          |> Enum.sort_by(fn {_col, dist} -> dist end, :desc)
          |> Enum.map(fn {col, _dist} -> col end)

        {row_char, ordered_cols}
      end

    waypoints =
      content
      |> String.trim()
      |> String.graphemes()

    set_map = Enum.frequencies(waypoints)

    {distance, _final_pos, _remaining} =
      Enum.reduce(1..length(waypoints), {0, "r", set_map}, fn _step, {acc, current, rem_counts} ->
        next_color = Enum.find(preferences[current], fn c -> Map.get(rem_counts, c, 0) > 0 end)
        step_dist = matrix[current][next_color]
        updated_counts = Map.update!(rem_counts, next_color, &(&1 - 1))

        {acc + step_dist, next_color, updated_counts}
      end)

    IO.puts(distance)

  {:error, reason} ->
    IO.puts("Failed to read input: #{reason}")
end
