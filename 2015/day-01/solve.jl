# Advent of Code 2015 - Day 1
# https://adventofcode.com/2015/day/1

const INPUT = joinpath(@__DIR__, "input.txt")

part1(input) = count(==('('), input) - count(==(')'), input)

function part2(input)
    current = 0
    for (i, c) in enumerate(input)
        current += c == '(' ? 1 : -1
        current == -1 && return i
    end
end

# Run as a script: julia solve.jl
# Or in the REPL:   includet("solve.jl"); input = read(INPUT, String); part1(input)
if abspath(PROGRAM_FILE) == @__FILE__
    input = read(INPUT, String)
    println("Part 1: ", part1(input))
    println("Part 2: ", part2(input))
end
