func test=
    keys::=(0:)
    for r in 0..499 do
        keys[r]:="k"+tostr(r)
    end

    total:=0

    for r in 0..399 do
        m::=[:]

        for j in 0..499 do
            m{keys[j]}:=j+r
        end

        for j in 0..499 do
            m{keys[j]}+:=j rem 5
        end

        for j in 0..499 do
            total+:=m{keys[j]}
        end

    end

    return total
end

to 20 do
    x:=test()
end

println x
