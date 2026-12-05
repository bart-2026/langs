function main()
	for n=1,30000 do
		data={1971,51,28,100,22, 2008,10,26,40,5, 78,347,1,0,848, 9,100,701,2014,23, 8,4355,7,60,99}

		while true do
			swapped=false

			for i=1,#data-1 do
				if data[i]>data[i+1] then
					swapped=true
					t=data[i]
					data[i]=data[i+1]
					data[i+1]=t
				end
			end
			if swapped==false then
				break
			end
		end
	end

	for i=1,#data do
		print(data[i])
	end
end

main()
