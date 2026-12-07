# Advent of Code 2026 - Day 7
# https://adventofcode.com/2026/day/7

const INPUT = joinpath(@__DIR__, "input.txt")

function read_positions(path)

    input = read(path, String)
    lines = split(strip(input), "\n")
    nb_lines = length(lines)

    id_by_name = Dict(name => id for (id, name) in enumerate(unique([m.match for m in eachmatch(r"[A-Z]+", input)])))

    a = zeros(Int, nb_lines, length(id_by_name))
    b = zeros(Complex{Int}, nb_lines)

    for (l, line) in enumerate(lines)

        if (m = match(r"^(?<name>[A-Z]+) is at (?<x>[-+]?\d+),(?<y>[-+]?\d+)$", line)) !== nothing

            a[l, id_by_name[m["name"]]] = 1
            b[l] = parse(Int, m["x"]) + im*parse(Int, m["y"])

        elseif (m = match(r"^(?<name>[A-Z]+) is (?<x>[-+]?\d+),(?<y>[-+]?\d+) from (?<anchor>[A-Z]+)$", line)) !== nothing

            a[l, id_by_name[m["name"]]] = 1
            a[l, id_by_name[m["anchor"]]] = -1
            b[l] = parse(Int, m["x"]) + im*parse(Int, m["y"])

        elseif (m = match(r"^(?<name>[A-Z]+) is between (?<p1>[A-Z]+) and (?<p2>[A-Z]+)$", line)) !== nothing

            a[l, id_by_name[m["name"]]] = 2
            a[l, id_by_name[m["p1"]]] = -1
            a[l, id_by_name[m["p2"]]] = -1

        else
            error("unknown instruction : $line")
        end

    end

    return (id_by_name, round.(Complex{Int}, a\b))

end

lookat(id_by_name, positions, name) = join(reim(positions[id_by_name[name]]), ",")

part1(id_by_name, positions) = lookat(id_by_name, positions, "SHOVEL")
part2(id_by_name, positions) = lookat(id_by_name, positions, "X")

# Run as a script: julia solve.jl
if abspath(PROGRAM_FILE) == @__FILE__
    (id_by_name, positions) = read_positions(INPUT)
    println("Part 1: ", part1(id_by_name, positions))
    println("Part 2: ", part2(id_by_name, positions))
end
