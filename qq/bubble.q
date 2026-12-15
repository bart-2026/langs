proc start=

	var data0:=(1971,51,28,100,22, 2008,10,26,40,5, 78,347,1,0,848, 9,100,701,2014,23, 8,4355,7,60,99)
!	println "UNSORTED DATA0:",data0,data0.upb

	to 30'000 do
		data::=data0

		repeat
			swapped:=0
			for i:=1 to data.len-1 do
				if data[i]>data[i+1] then
					swapped:=1
					swap(data[i], data[i+1])
!					t:=data[i]
!					data[i]:=data[i+1]
!					data[i+1]:=t

				fi
			od
		until not swapped
	od

!	println "SORTED DATA:",data
end
