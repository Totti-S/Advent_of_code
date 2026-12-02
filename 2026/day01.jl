
content = Base.read("2026/data/day01_data.txt", String)
lines = split(content, "\n")
# Convert to ints
ids = Int[]
foreach(x -> push!(ids, parse(Int, x)), lines)

counts = Dict()
top_three = Int[]
bottom_three = Int[]

for id in ids 
    if id ∉ keys(counts)
        counts[id] = 0
    end
    counts[id] += 1
end

for _ in range(0, 2)
    max_val = maximum(values(counts))
    max_key = first(k for (k, v) in counts if v == max_val)
    
    min_val = minimum(values(counts))
    min_key = first(k for (k, v) in counts if v == min_val)

    push!(top_three, max_key)
    push!(bottom_three, min_key)
    delete!(counts, max_key)
    if min_key != max_key
        delete!(counts, min_key)
    end
end

silver = prod(top_three)
gold = prod(bottom_three)
println("Silver answer: $silver")
println("Gold answer: $gold")