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

		start = "r"

		{distance, _final_pos} =
		content
		|> String.trim()
		|> String.graphemes()
		|> Enum.reduce({0, "r"}, fn waypoint, {acc, current} ->
			step_distance = matrix[current][waypoint]
			{acc + step_distance, waypoint}
		end)

		IO.puts(distance)

	{:error, reason} -> 
		IO.puts("Failed to read input: #{reason}")
end

