!N-sieve benchmark

proc nsieve(m)=

flags:=new(list, m, 1)

count:=0

for i:=3 to m do
	if flags[i] then
		++count
		j:=i+i
		while j<=m do
			if flags[j] then
				flags[j]:=0
			fi
			j+:=i
		od
	fi
od

println "Primes up to ",m,": ",count
end

nsieve(5 million)
!nsieve(10000)
