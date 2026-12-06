# Advent of Code 2026 - Day 6
# https://adventofcode.com/2026/day/6

const INPUT = joinpath(@__DIR__, "input.txt")

function read_grid(str)

    names = unique([m.match for m in eachmatch(r"\d+", str)])
    indexes = Dict(n=>i for (i, n) in enumerate(names))
    adj = falses(length(names), length(names))

    for l in split(str)
        ids = [indexes[m.match] for m in eachmatch(r"\d+", l)]
        adj[ids[1], ids[2:end]] .= true
    end

    return (names, indexes, adj .| adj')

end

function part1(names, _, adj)

    while length(names) > 1
        inner = vec(sum(adj; dims=1)) .== 4
        all(inner) && error("No border found.")
        names = names[inner]
        adj = adj[inner, inner]
    end

    return parse(Int, names[1])

end

function part2(names, indexes, adj)

    n = isqrt(length(names)) - 1

    id1, v1 = indexes["1"], 47+30im
    id2, v2 = indexes["2"], 29+59im
    id3, v3 = indexes["3"], 56+35im

    id2026 = indexes["2026"]

    function dist(p1, p2)

        visited = Set{Int}()
        current = [p1]

        l = 0
        while p2 ∉ current
            union!(visited, current)
            current = findall(vec(any(adj[current, :]; dims=1)))
            filter!(∉(visited), current)
            isempty(current) && error("Path between $p1 and $p2 not found.")
            l += 1
        end

        return l

    end

    corners = findall(==(2), vec(sum(adj; dims=1)))
    A = corners[1]
    B = corners[findfirst(c -> dist(A, c) == n, corners)]

    function coord(p)
        dA, dB = dist(A, p), dist(B, p)
        (dA - dB + n)÷2 + im*((dA + dB - n)÷2)
    end

    c1, c2, c3, c2026 = coord.([id1, id2, id3, id2026])

    h = only(filter(f -> f(c2)==v2 && f(c3)==v3,
        [z -> v1+f(g(h(z-c1))) for f in (identity, conj) for g in (identity, z -> im*z) for h in (identity, -)]))

    join(reim(h(c2026)), ",")

end

# Run as a script: julia solve.jl
if abspath(PROGRAM_FILE) == @__FILE__
    (names, indexes, adj) = read_grid(read(INPUT, String))
    println("Part 1: ", part1(names, indexes, adj))
    println("Part 2: ", part2(names, indexes, adj))
end
