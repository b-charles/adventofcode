# Advent of Code 2026 - Day 1
# https://adventofcode.com/2026/day/1

const INPUT = joinpath(@__DIR__, "input.txt")

function sorted_crates(path)
    crates = parse.(Int, split(read(path, String)))
    # return sort(unique(crates), by = c -> count(==(c), crates))
    h = Dict{Int,Int}()
    for c in crates
        h[c] = get(h, c, 0) + 1
    end
    return first.(sort(collect(h), by = last))
end

part1(crates) = prod(last(crates,3))
part2(crates) = prod(first(crates,3))

# Run as a script: julia solve.jl
# Or in the REPL:  includet("solve.jl"); crates = sorted_crates(INPUT); part1(crates)
if abspath(PROGRAM_FILE) == @__FILE__
    crates = sorted_crates(INPUT)
    println("Part 1: ", part1(crates))
    println("Part 2: ", part2(crates))
end
