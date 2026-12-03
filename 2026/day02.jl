colors = "roygbv"

content = Base.read("2026/data/day02_data.txt", String)
lines = split(content, "\n")
# For Gold star
amounts = Dict(
    'r' => 0,
    'o' => 0,
    'y' => 0,
    'g' => 0,
    'b' => 0,
    'v' => 0,
)
orders = lines[1]
# orders = orders[1:end]
# orders = "roygbvroygbvroygbv"

current_index = 1
wrapped_count = 0
for order in orders
    amounts[order] += 1
    idx = findfirst(order, colors)
    if current_index >= idx # Wrapped
        global wrapped_count += 1
    end
    global current_index = idx
end

total_distance = wrapped_count * 6 + current_index - 1
println("Silver: $total_distance")

# The algorithm was descriped and it was like this:
# r -> v -> b -> g -> y -> o
gold_distance = 0
wrapped_count = 0
current_color = 'r'
optimized_order = "rvbgyo"
for order in optimized_order
    amount = amounts[order]
    if amount == 0
        continue
    end
    Δ = findfirst(order, colors) - findfirst(current_color, colors)
    if Δ <= 0
        Δ += 6
    end
    global gold_distance += Δ
    global wrapped_count += amount - 1
    global current_color = order
end

gold_distance += wrapped_count * 6
println("Gold: $gold_distance")