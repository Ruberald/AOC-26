case File.read("input_1") do
	{:ok, content} ->
		set =
		content
		|> String.split()
		|> Enum.map(&String.to_integer/1)
		|> Enum.frequencies()
		|> Enum.map(fn {item, count} -> {count, item} end)
		|> :gb_sets.from_list()

		{{_, x1}, rem_set} = :gb_sets.take_smallest(set)
		{{_, x2}, rem_set} = :gb_sets.take_smallest(rem_set)
		{{_, x3}, rem_set} = :gb_sets.take_smallest(rem_set)

		IO.puts(x1 * x2 * x3)

	{:error, reason} -> 
		IO.puts("Failed to read input: #{reason}")
end