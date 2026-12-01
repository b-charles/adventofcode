# Advent of Code 2015 - Day 2
# https://adventofcode.com/2015/day/2

const INPUT = joinpath(@__DIR__, "input.txt")

boxes(input) = (sort(parse.(Int, split(line, "x"))) for line in split(input))

part1(input) = sum(3a*b + 2b*c + 2a*c for (a, b, c) in boxes(input))
part2(input) = sum(2(a+b) + a*b*c for (a, b, c) in boxes(input))

# Run as a script: julia solve.jl
# Or in the REPL:   includet("solve.jl"); input = read(INPUT, String); part1(input)
if abspath(PROGRAM_FILE) == @__FILE__
    input = read(INPUT, String)
    println("Part 1: ", part1(input))
    println("Part 2: ", part2(input))
end
