# Advent of Code 2026 - Day 3
# https://adventofcode.com/2026/day/3

const INPUT = joinpath(@__DIR__, "input.txt")

forest(path) = stack(split(read(path, String)); dims=1) .== '#'

function is_tree_square(forest, top_left, top_right)

    d = top_right - top_left
    (d[1] <= 0 || d[2] < 0) && return false

    v = CartesianIndex(-d[2], d[1])
    bottom_left = top_left + v
    bottom_right = top_right + v

    return get(forest, top_left, false) &&
        get(forest, top_right, false) &&
        get(forest, bottom_left, false) &&
        get(forest, bottom_right, false)

end

part1(forest) = count(is_tree_square(forest, t, CartesianIndex(x, t[2]))
                      for t in findall(forest) for x in (t[1]+1):size(forest, 1))

function part2(forest)
    trees = findall(forest)
    count(is_tree_square(forest, trees[i], trees[j])
          for i in eachindex(trees) for j in (i+1):lastindex(trees))
end

# Run as a script: julia solve.jl
if abspath(PROGRAM_FILE) == @__FILE__
    f = forest(INPUT)
    println("Part 1: ", part1(f))
    println("Part 2: ", part2(f))
end
