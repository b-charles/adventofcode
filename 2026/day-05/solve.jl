# Advent of Code 2026 - Day 5
# https://adventofcode.com/2026/day/5

const INPUT = joinpath(@__DIR__, "input.txt")

function read_button(str)

    if (m = match(r"^\[(\d+)\]$", str)) !== nothing
        press_v = parse(Int, m[1])
        current -> 10*current + press_v
    elseif (m = match(r"^\[\*(\d+)\]$", str)) !== nothing
        mul_v = parse(Int, m[1])
        current -> current * mul_v
    elseif (m = match(r"^\[/(\d+)\]$", str)) !== nothing
        div_v = parse(Int, m[1])
        current -> current ÷ div_v
    elseif (m = match(r"^\[(\d+)->(\d+)\]$", str)) !== nothing
        sub_a, sub_b = parse.(Int, m)
        current -> evalpoly(10, replace(digits(current), sub_a => sub_b))
    elseif str=="[oct]"
        current -> evalpoly(10, digits(current, base=8))
    elseif str=="[bksp]"
        current -> current ÷ 10
    else
        error("unknown button : $str")
    end

end

read_buttons(path) = map(read_button, split(read(path, String)))

function part1(buttons)
    with_id = vcat(identity, buttons)
    sum(unique(b3(b2(b1(0))) for b1 in with_id, b2 in with_id, b3 in with_id))
end

function part2!(current, hits, buttons)

    (current > 9999 || current ∈ hits) && return
    push!(hits, current)

    for b in buttons
        part2!(b(current), hits, buttons)
    end

end

function part2(buttons)
    s = Set{Int}()
    part2!(0, s, buttons)
    sum(s)
end

# Run as a script: julia solve.jl
if abspath(PROGRAM_FILE) == @__FILE__
    buttons = read_buttons(INPUT)
    println("Part 1: ", part1(buttons))
    println("Part 2: ", part2(buttons))
end
