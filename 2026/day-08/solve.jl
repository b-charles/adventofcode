# Advent of Code 2026 - Day 8
# https://adventofcode.com/2026/day/8

const INPUT = joinpath(@__DIR__, "input.txt")
const IN_REGEXP = [r"^Seed: (\w+)$", r"^Password start: (\d+)$", r"^Password length: (\d+)$"]

function read_input(path)

    lines = split(strip(read(path, String)), "\n")

    length(lines) == length(IN_REGEXP) || error("Input format error: invalid line number")

    out = map(zip(lines, IN_REGEXP)) do (line, r)
        m = match(r, line)
        m !== nothing || error("Input format error: $line")
        m[1]
    end

    return (out[1], parse(Int, out[2]), parse(Int, out[3]))

end

fold(p, len_n, n) = p > len_n - n ? len_n + n - p : p

function resolve(seed, start, len)

    l, e = length(seed), start+len-1

    m = e - l
    n = (isqrt(1 + 8*m) - 1) ÷ 2
    n*(n+1)÷2 < m && (n += 1)
    len_n = l + n*(n+1)÷2

    pos = collect(start:e)
    prev = similar(pos)
    while (prev.=fold.(pos, len_n, n); all(>(l), prev))
        pos, prev = prev, pos
        len_n, n = len_n - n, n - 1
    end

    required = maximum(pos)

    buf = collect(seed)
    k = 1
    while length(buf) < required
        append!(buf, @view buf[(2k-1):-1:k])
        k += 1
    end

    @assert k-1 == n "Number of iterations $(k-1) should be equal to $n"

    return String(buf[pos])

end

# Run as a script: julia solve.jl
if abspath(PROGRAM_FILE) == @__FILE__
    (seed, start, len) = read_input(INPUT)
    println("Part 1: ", resolve(seed, start, len))
    println("Part 2: ", resolve(seed, start+100000000000000, len))
end
