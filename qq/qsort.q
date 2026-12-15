const size=1000'000

!const size=100


proc main=
	data:=getdata(size)

!	DATA::=(0:10,9,8,7,6,5,4,3,2,1)

	println data.len
tt:=clock()

!	data:=bubblem_sort(data)
!	bubble_sort(data)
!	bubble2_sort(data)
!	sinsertion_sort(data)
!	sselect_sort(data)


	to 1 do
		sdata ::=data
		isort(sdata)
	end

tt:=clock()-tt
cpl tt

	println data[1..5],"...",data[$-4..$]
	println sdata[1..5],"...",sdata[$-4..$]
	println sdata.len

end

func getdata(size)=
	data:=new(list,size)
	for i:=1 to size do
!		data[i]:=size-i+1
		data[i]:=(size-i+1) ixor 654321
	end
	data
end

proc isort(a,?ll,?rr)=
#inplace quicksort of a, which is anything that is indexable
#ll rr are used for recursive calls
	if ll.isvoid then
		ll:=a.lwb
		rr:=a.upb
	fi

	i:=ll
	j:=rr

	pivot:=a[(ll+rr)%2]

	repeat
		while pivot>a[i] and i<rr do ++i od
		while pivot<a[j] and j>ll do --j od
		if i<=j then
			swap(a[i],a[j])
			++i
			--j
		fi
	until i>j
	if ll<j then isort(a,ll,j) fi
	if i<rr then isort(a,i,rr) fi
end

