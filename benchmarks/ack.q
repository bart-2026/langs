func ack(m,n)=
    if m=0 then
        n+1
    elsif n=0 then
        ack(m-1,1)
    else
        ack(m-1,ack(m,n-1))
    fi
end

proc main=
    a:=ack(3,10)
	println =a
end
