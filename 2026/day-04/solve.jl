# Advent of Code 2026 - Day 4
# https://adventofcode.com/2026/day/4

const INPUT = joinpath(@__DIR__, "input.txt")

const VALUES = Dict('?' => -1, 'r' => 0, 'o' => 1, 'y' => 2, 'g' => 3, 'b' => 4, 'v' => 5)
read_barcodes(path) = [[VALUES[b] for b in line] for line in split(read(path, String))]

has_period(barcode, len) = all(o -> allequal(x for x in @view(barcode[o:len:end]) if x >= 0), 1:len)
search_length(barcode) = findfirst(len -> has_period(barcode, len), eachindex(barcode))

part1(barcodes) = sum(search_length, barcodes)
part2(barcodes) = search_length(reduce(vcat, barcodes))

# Run as a script: julia solve.jl
if abspath(PROGRAM_FILE) == @__FILE__
    barcodes = read_barcodes(INPUT)
    println("Part 1: ", part1(barcodes))
    println("Part 2: ", part2(barcodes))
end
