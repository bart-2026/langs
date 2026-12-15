
func bottomuptree(depth)=
	if depth>0 then
		(bottomuptree(depth-1),bottomuptree(depth-1))
	else
		(0,0)
	fi
end

func itemcheck(tree)=
	if tree[1].islist then
		1 + itemcheck(tree[1]) + itemcheck(tree[2])
	else
		1
	fi
end

proc main=
n:=15

mindepth:=4
maxdepth:=mindepth+2
if maxdepth<n then maxdepth:=n fi

stretchdepth:=maxdepth+1
stretchtree:=bottomuptree(stretchdepth)

println "Stretch tree of depth:",stretchdepth,"	check:",itemcheck(stretchtree)

longlivedtree := bottomuptree(maxdepth)

for depth:=mindepth to maxdepth do
		iterations:=1<<(maxdepth-depth+mindepth)
		check := 0

		to iterations do
				check := check + itemcheck(bottomuptree(depth))
		end
!		println iterations,"\ttrees of depth",depth,"	check:",check
		fprintln "#\tTrees of depth #\tcheck: #",iterations, depth,check
		++depth
end

println "long lived tree of depth ",maxdepth,"	check:",itemcheck(longlivedtree)

end

