# Advent of Code 2026 - Day 2
# https://adventofcode.com/2026/day/2

const INPUT = joinpath(@__DIR__, "input.txt")

program(path) = [findfirst(c, "roygbv") - 1 for c in strip(read(path, String))]

part1(p) = p[1] + sum(c -> mod1(c, 6), diff(p))

function part2(p)
    @assert 5 ∈ p && 1 ∈ p "The input needs at least one 'v' and one 'o'"
    return length(p)*6 - 5
end

# Run as a script: julia solve.jl
# Or in the REPL:  includet("solve.jl"); p = program(INPUT); println("Part 1: ", part1(p))
if abspath(PROGRAM_FILE) == @__FILE__
    p = program(INPUT)
    println("Part 1: ", part1(p))
    println("Part 2: ", part2(p))
end
