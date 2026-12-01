# Advent of Code 2015 - Day 3
# https://adventofcode.com/2015/day/3

const INPUT = joinpath(@__DIR__, "input.txt")

const DIRS = Dict{Char,Complex{Int}}('^' => im, '>' => 1, 'v' => -im, '<' => -1)
directions(input) = (DIRS[d] for d in strip(input))

function visited(moves)
    pos = 0im
    seen = Set(pos)
    for m in moves
        pos += m
        push!(seen, pos)
    end
    return seen
end

part1(input) = length(visited(directions(input)))

function part2(input)
    dirs = collect(directions(input))
    return length(visited(@view dirs[1:2:end]) ∪ visited(@view dirs[2:2:end]))
end

# Run as a script: julia solve.jl
# Or in the REPL:   includet("solve.jl"); input = read(INPUT, String); part1(input)
if abspath(PROGRAM_FILE) == @__FILE__
    input = read(INPUT, String)
    println("Part 1: ", part1(input))
    println("Part 2: ", part2(input))
end
